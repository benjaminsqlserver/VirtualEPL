namespace VirtualEPL.Models
{
    public class Season
    {
        public int SeasonId { get; set; }
        public int SeasonNumber { get; set; }
        public string SeasonName { get; set; } = string.Empty;
        public DateTime SimulatedDate { get; set; }
    }
}
