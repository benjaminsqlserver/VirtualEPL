namespace VirtualEPL.Models
{
    public class Fixture
    {
        public int FixtureId { get; set; }
        public string HomeTeamCode { get; set; } = string.Empty;
        public int HomeScore { get; set; }
        public string AwayTeamCode { get; set; } = string.Empty;
        public int AwayScore { get; set; }
        public int SeasonNumber { get; set; }
        public int Matchday { get; set; }
    }

}
