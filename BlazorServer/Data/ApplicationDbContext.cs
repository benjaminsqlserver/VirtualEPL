using Microsoft.EntityFrameworkCore;
using VirtualEPL.Models;

namespace VirtualEPL.Data
{
    public class ApplicationDbContext : DbContext
    {
        public ApplicationDbContext(DbContextOptions<ApplicationDbContext> options)
            : base(options)
        {
        }

        public DbSet<Team> Teams { get; set; }
        public DbSet<Season> Seasons { get; set; }
        public DbSet<Fixture> Fixtures { get; set; }
        public DbSet<HistoricalResult> HistoricalResults { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            modelBuilder.Entity<Team>(entity =>
            {
                entity.HasKey(e => e.TeamId);
                entity.Property(e => e.TeamCode).HasMaxLength(3).IsRequired();
                entity.Property(e => e.TeamName).HasMaxLength(100).IsRequired();
                entity.HasIndex(e => e.TeamCode).IsUnique();
            });

            modelBuilder.Entity<Season>(entity =>
            {
                entity.HasKey(e => e.SeasonId);
                entity.Property(e => e.SeasonNumber).IsRequired();
                entity.Property(e => e.SeasonName).HasMaxLength(50).IsRequired();
                entity.HasIndex(e => e.SeasonNumber).IsUnique();
            });

            modelBuilder.Entity<Fixture>(entity =>
            {
                entity.HasKey(e => e.FixtureId);
                entity.Property(e => e.HomeTeamCode).HasMaxLength(3).IsRequired();
                entity.Property(e => e.AwayTeamCode).HasMaxLength(3).IsRequired();
                entity.HasIndex(e => e.SeasonNumber);
                entity.HasIndex(e => e.Matchday);
            });

            modelBuilder.Entity<HistoricalResult>(entity =>
            {
                entity.HasKey(e => e.HistoricalResultId);
                entity.Property(e => e.HomeTeamCode).HasMaxLength(3).IsRequired();
                entity.Property(e => e.AwayTeamCode).HasMaxLength(3).IsRequired();
                entity.HasIndex(e => new { e.HomeTeamCode, e.AwayTeamCode });
            });
        }
    }

}
