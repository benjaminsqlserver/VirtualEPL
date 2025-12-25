using Microsoft.EntityFrameworkCore;
using VirtualEPL.Data;
using VirtualEPL.Models;

namespace VirtualEPL.Services
{
    public class SeasonService : ISeasonService
    {
        private readonly ApplicationDbContext _context;
        private readonly Random _random = new();

        public SeasonService(ApplicationDbContext context)
        {
            _context = context;
        }

        public async Task<Season> SimulateNewSeasonAsync()
        {
            // Get the next season number
            var lastSeasonNumber = await _context.Seasons
                .OrderByDescending(s => s.SeasonNumber)
                .Select(s => s.SeasonNumber)
                .FirstOrDefaultAsync();

            var newSeasonNumber = lastSeasonNumber + 1;

            // Create new season
            var season = new Season
            {
                SeasonNumber = newSeasonNumber,
                SeasonName = $"Season {newSeasonNumber}",
                SimulatedDate = DateTime.Now
            };

            _context.Seasons.Add(season);
            await _context.SaveChangesAsync();

            // Get all teams
            var teams = await _context.Teams.Select(t => t.TeamCode).ToListAsync();

            // Generate fixtures for all 38 matchdays
            await GenerateFixturesAsync(newSeasonNumber, teams);

            return season;
        }

        public async Task<List<Team>> GetTeamsAsync()
        {
            return await _context.Teams.OrderBy(t => t.TeamName).ToListAsync();
        }

        private async Task GenerateFixturesAsync(int seasonNumber, List<string> teams)
        {
            var fixtures = new List<Fixture>();
            var teamCount = teams.Count;

            // First half of season (Matchdays 1-19): Each team plays every other team once
            var firstHalfFixtures = GenerateRoundRobinFixtures(teams, 1, 19);

            // Second half of season (Matchdays 20-38): Reverse fixtures
            var secondHalfFixtures = GenerateReverseFixtures(firstHalfFixtures, 20);

            fixtures.AddRange(firstHalfFixtures);
            fixtures.AddRange(secondHalfFixtures);

            // Assign random results from historical data
            foreach (var fixture in fixtures)
            {
                var result = await GetRandomHistoricalResultAsync(fixture.HomeTeamCode, fixture.AwayTeamCode);
                fixture.HomeScore = result.HomeScore;
                fixture.AwayScore = result.AwayScore;
                fixture.SeasonNumber = seasonNumber;
            }

            await _context.Fixtures.AddRangeAsync(fixtures);
            await _context.SaveChangesAsync();
        }

        private List<Fixture> GenerateRoundRobinFixtures(List<string> teams, int startMatchday, int endMatchday)
        {
            var fixtures = new List<Fixture>();
            var teamCount = teams.Count;
            var matchdaysNeeded = teamCount - 1; // 19 matchdays for 20 teams

            if (teamCount % 2 != 0)
            {
                teams = new List<string>(teams) { "BYE" }; // Add dummy team for odd numbers
                teamCount = teams.Count;
            }

            var teamsArray = teams.ToArray();
            int currentMatchday = startMatchday;

            for (int round = 0; round < matchdaysNeeded && currentMatchday <= endMatchday; round++)
            {
                for (int i = 0; i < teamCount / 2; i++)
                {
                    var home = teamsArray[i];
                    var away = teamsArray[teamCount - 1 - i];

                    if (home != "BYE" && away != "BYE")
                    {
                        // Alternate home/away to add variety
                        if (round % 2 == 0)
                        {
                            fixtures.Add(new Fixture
                            {
                                HomeTeamCode = home,
                                AwayTeamCode = away,
                                Matchday = currentMatchday
                            });
                        }
                        else
                        {
                            fixtures.Add(new Fixture
                            {
                                HomeTeamCode = away,
                                AwayTeamCode = home,
                                Matchday = currentMatchday
                            });
                        }
                    }
                }

                // Rotate teams (keep first team fixed)
                var temp = teamsArray[teamCount - 1];
                Array.Copy(teamsArray, 1, teamsArray, 2, teamCount - 2);
                teamsArray[1] = temp;

                currentMatchday++;
            }

            return fixtures;
        }

        private List<Fixture> GenerateReverseFixtures(List<Fixture> firstHalfFixtures, int startMatchday)
        {
            var reverseFixtures = new List<Fixture>();
            int matchday = startMatchday;
            var fixturesByMatchday = firstHalfFixtures.GroupBy(f => f.Matchday).OrderBy(g => g.Key);

            foreach (var group in fixturesByMatchday)
            {
                foreach (var fixture in group)
                {
                    reverseFixtures.Add(new Fixture
                    {
                        HomeTeamCode = fixture.AwayTeamCode,
                        AwayTeamCode = fixture.HomeTeamCode,
                        Matchday = matchday
                    });
                }
                matchday++;
            }

            return reverseFixtures;
        }

        private async Task<(int HomeScore, int AwayScore)> GetRandomHistoricalResultAsync(string homeTeam, string awayTeam)
        {
            // Get all historical results for this matchup
            var results = await _context.HistoricalResults
                .Where(r => r.HomeTeamCode == homeTeam && r.AwayTeamCode == awayTeam)
                .ToListAsync();

            if (results.Any())
            {
                var selectedResult = results[_random.Next(results.Count)];
                return (selectedResult.HomeScore, selectedResult.AwayScore);
            }

            // If no historical data, return a random score (0-5 goals each team)
            return (_random.Next(0, 6), _random.Next(0, 6));
        }

        public async Task<List<Season>> GetAllSeasonsAsync()
        {
            return await _context.Seasons
                .OrderByDescending(s => s.SeasonNumber)
                .ToListAsync();
        }

        public async Task<List<Fixture>> GetFixturesBySeasonAsync(int seasonNumber)
        {
            return await _context.Fixtures
                .Where(f => f.SeasonNumber == seasonNumber)
                .OrderBy(f => f.Matchday)
                .ThenBy(f => f.FixtureId)
                .ToListAsync();
        }

        public async Task<List<LeagueStanding>> GetLeagueTableAsync(int seasonNumber)
        {
            var fixtures = await GetFixturesBySeasonAsync(seasonNumber);
            var teams = await _context.Teams.ToDictionaryAsync(t => t.TeamCode, t => t.TeamName);

            var standings = new Dictionary<string, LeagueStanding>();

            // Initialize standings for all teams
            foreach (var team in teams)
            {
                standings[team.Key] = new LeagueStanding
                {
                    TeamCode = team.Key,
                    TeamName = team.Value
                };
            }

            // Calculate standings from fixtures
            foreach (var fixture in fixtures)
            {
                var homeStanding = standings[fixture.HomeTeamCode];
                var awayStanding = standings[fixture.AwayTeamCode];

                homeStanding.Played++;
                awayStanding.Played++;

                homeStanding.GoalsFor += fixture.HomeScore;
                homeStanding.GoalsAgainst += fixture.AwayScore;
                awayStanding.GoalsFor += fixture.AwayScore;
                awayStanding.GoalsAgainst += fixture.HomeScore;

                if (fixture.HomeScore > fixture.AwayScore)
                {
                    homeStanding.Won++;
                    homeStanding.Points += 3;
                    awayStanding.Lost++;
                }
                else if (fixture.HomeScore < fixture.AwayScore)
                {
                    awayStanding.Won++;
                    awayStanding.Points += 3;
                    homeStanding.Lost++;
                }
                else
                {
                    homeStanding.Drawn++;
                    awayStanding.Drawn++;
                    homeStanding.Points++;
                    awayStanding.Points++;
                }
            }

            // Sort and assign positions
            var sortedStandings = standings.Values
                .OrderByDescending(s => s.Points)
                .ThenByDescending(s => s.GoalDifference)
                .ThenByDescending(s => s.GoalsFor)
                .ToList();

            for (int i = 0; i < sortedStandings.Count; i++)
            {
                sortedStandings[i].Position = i + 1;
            }

            return sortedStandings;
        }
    }

}
