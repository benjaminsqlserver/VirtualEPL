using Microsoft.AspNetCore.Components;
using Microsoft.AspNetCore.Components.Web;
using Microsoft.JSInterop;
using Radzen;
using Radzen.Blazor;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using VirtualEPL.Models;
using VirtualEPL.Services;

namespace VirtualEPL.Components.Pages
{
    public partial class SimulateSeason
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

        private List<Season> seasons;
        private int nextSeasonNumber = 1;
        private bool isSimulating = false;

        [Inject]
        protected SecurityService Security { get; set; }

        protected override async Task OnInitializedAsync()
        {
            await LoadSeasons();
        }

        private async Task LoadSeasons()
        {
            seasons = await SeasonService.GetAllSeasonsAsync();
            nextSeasonNumber = seasons?.Any() == true ? seasons.Max(s => s.SeasonNumber) + 1 : 1;
        }

        private async Task SimulateNewSeason()
        {
            try
            {
                isSimulating = true;
                StateHasChanged();

                var newSeason = await SeasonService.SimulateNewSeasonAsync();

                NotificationService.Notify(new NotificationMessage
                {
                    Severity = NotificationSeverity.Success,
                    Summary = "Success",
                    Detail = $"{newSeason.SeasonName} has been successfully simulated!",
                    Duration = 4000
                });

                await LoadSeasons();
            }
            catch (Exception ex)
            {
                NotificationService.Notify(new NotificationMessage
                {
                    Severity = NotificationSeverity.Error,
                    Summary = "Error",
                    Detail = $"Failed to simulate season: {ex.Message}",
                    Duration = 4000
                });
            }
            finally
            {
                isSimulating = false;
                StateHasChanged();
            }
        }


    }
}