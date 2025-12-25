using Microsoft.AspNetCore.Components;
using Microsoft.AspNetCore.Components.Web;
using Microsoft.AspNetCore.Mvc.Razor.Internal;
using Microsoft.JSInterop;
using Radzen;
using Radzen.Blazor;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using VirtualEPL.Models;
using VirtualEPL.Services;
using static System.Runtime.InteropServices.JavaScript.JSType;

namespace VirtualEPL.Components.Pages
{
    public partial class ViewFixtures
    {
        [Inject]
        protected IJSRuntime JSRuntime { get; set; }

        [Inject]
        protected NavigationManager NavigationManager { get; set; }

        [Inject]
        protected DialogService DialogService { get; set; }

        [Inject]
        protected TooltipService TooltipService { get; set; }

        [Inject]
        protected ContextMenuService ContextMenuService { get; set; }

        [Inject]
        protected NotificationService NotificationService { get; set; }

        [Inject]
        protected ISeasonService SeasonService { get; set; }

        [Parameter]
        public int? SeasonNumber { get; set; }

        private List<Season>? seasons;
        private int? selectedSeasonNumber;
        private List<Team>? availableTeams;
        private List<Fixture>? allFixtures;
        private List<Fixture> selectedFixtures = new List<Fixture>();
        private List<FixtureSelection> fixtureSelections = new List<FixtureSelection>();
        private RadzenDataGrid<Fixture>? grid;
        private bool showAllFixtures = false;

        [Inject]
        protected SecurityService Security { get; set; }

        protected override async Task OnInitializedAsync()
        {
            seasons = await SeasonService.GetAllSeasonsAsync();

            if (SeasonNumber.HasValue)
            {
                selectedSeasonNumber = SeasonNumber.Value;
            }
            else if (seasons?.Any() == true)
            {
                selectedSeasonNumber = seasons.First().SeasonNumber;
            }

            // Initialize 10 empty fixture selections
            for (int i = 0; i < 10; i++)
            {
                fixtureSelections.Add(new FixtureSelection());
            }

            if (selectedSeasonNumber.HasValue)
            {
                await LoadTeamsAndFixtures();
            }
        }

        private async Task OnSeasonChanged()
        {
            selectedFixtures.Clear();
            showAllFixtures = false;

            // Reset selections
            foreach (var selection in fixtureSelections)
            {
                selection.HomeTeamCode = null;
                selection.AwayTeamCode = null;
            }

            await LoadTeamsAndFixtures();
        }

        private async Task LoadTeamsAndFixtures()
        {
            if (selectedSeasonNumber.HasValue)
            {
                availableTeams = await SeasonService.GetTeamsAsync();
                allFixtures = await SeasonService.GetFixturesBySeasonAsync(selectedSeasonNumber.Value);
            }
        }

        private async Task LoadSelectedFixtures()
        {
            selectedFixtures.Clear();
            var notFoundFixtures = new List<int>();

            for (int i = 0; i < fixtureSelections.Count; i++)
            {
                var selection = fixtureSelections[i];

                if (string.IsNullOrWhiteSpace(selection.HomeTeamCode) ||
                    string.IsNullOrWhiteSpace(selection.AwayTeamCode))
                {
                    continue; // Skip incomplete selections
                }

                if (selection.HomeTeamCode == selection.AwayTeamCode)
                {
                    NotificationService.Notify(new NotificationMessage
                    {
                        Severity = NotificationSeverity.Warning,
                        Summary = "Invalid Selection",
                        Detail = $"Fixture {i + 1}: Home and away teams cannot be the same.",
                        Duration = 4000
                    });
                    continue;
                }

                // Find matching fixture
                var fixture = allFixtures?.FirstOrDefault(f =>
                    f.HomeTeamCode == selection.HomeTeamCode &&
                    f.AwayTeamCode == selection.AwayTeamCode);

                if (fixture != null)
                {
                    selectedFixtures.Add(fixture);
                }
                else
                {
                    notFoundFixtures.Add(i + 1);
                }
            }

            if (notFoundFixtures.Any())
            {
                NotificationService.Notify(new NotificationMessage
                {
                    Severity = NotificationSeverity.Warning,
                    Summary = "Fixtures Not Found",
                    Detail = $"Could not find results for fixture(s): {string.Join(", ", notFoundFixtures)}",
                    Duration = 5000
                });
            }

            if (selectedFixtures.Any())
            {
                NotificationService.Notify(new NotificationMessage
                {
                    Severity = NotificationSeverity.Success,
                    Summary = "Success",
                    Detail = $"Loaded {selectedFixtures.Count} fixture result(s).",
                    Duration = 3000
                });
            }
            else
            {
                NotificationService.Notify(new NotificationMessage
                {
                    Severity = NotificationSeverity.Info,
                    Summary = "No Results",
                    Detail = "Please select valid fixtures to view results.",
                    Duration = 3000
                });
            }

            showAllFixtures = false;
            StateHasChanged();
        }

        private async Task DownloadResults()
        {
            if (!selectedFixtures.Any())
            {
                return;
            }

            var csv = "Matchday,Home Team,Home Score,Away Score,Away Team,Fixture ID\n";

            foreach (var fixture in selectedFixtures)
            {
                csv += $"{fixture.Matchday},{fixture.HomeTeamCode},{fixture.HomeScore},{fixture.AwayScore},{fixture.AwayTeamCode},{fixture.FixtureId}\n";
            }

            var fileName = $"fixtures_season_{selectedSeasonNumber}_{DateTime.Now:yyyyMMdd_HHmmss}.csv";

            await JSRuntime.InvokeVoidAsync("downloadFile", fileName, csv);

            NotificationService.Notify(new NotificationMessage
            {
                Severity = NotificationSeverity.Success,
                Summary = "Download Started",
                Detail = $"Downloading {selectedFixtures.Count} fixture results.",
                Duration = 3000
            });
        }

        private async Task ReloadAllFixtures()
        {
            selectedFixtures.Clear();
            showAllFixtures = true;

            // Reset selections
            foreach (var selection in fixtureSelections)
            {
                selection.HomeTeamCode = null;
                selection.AwayTeamCode = null;
            }

            if (selectedSeasonNumber.HasValue)
            {
                allFixtures = await SeasonService.GetFixturesBySeasonAsync(selectedSeasonNumber.Value);
            }

            NotificationService.Notify(new NotificationMessage
            {
                Severity = NotificationSeverity.Info,
                Summary = "Reloaded",
                Detail = "All fixtures have been reloaded.",
                Duration = 2000
            });

            StateHasChanged();
        }

       

    }

    public class FixtureSelection
    {
        public string? HomeTeamCode { get; set; }
        public string? AwayTeamCode { get; set; }
    }
}