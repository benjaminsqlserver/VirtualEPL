using VirtualEPL.Models;

namespace VirtualEPL.Services
{
    public interface ISeasonService
    {
        Task<List<Season>> GetAllSeasonsAsync();
        Task<List<Fixture>> GetFixturesBySeasonAsync(int seasonNumber);
        Task<List<LeagueStanding>> GetLeagueTableAsync(int seasonNumber);
        Task<List<Team>> GetTeamsAsync();
        Task<Season> SimulateNewSeasonAsync();
    }
}