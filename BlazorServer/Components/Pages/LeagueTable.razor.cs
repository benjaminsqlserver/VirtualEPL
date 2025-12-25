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
    public partial class LeagueTable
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
        private string selectedSeasonName = string.Empty;
        private List<LeagueStanding>? standings;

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

            if (selectedSeasonNumber.HasValue)
            {
                await LoadStandings();
            }
        }

        private async Task OnSeasonChanged()
        {
            await LoadStandings();
        }

        private async Task LoadStandings()
        {
            if (selectedSeasonNumber.HasValue)
            {
                standings = await SeasonService.GetLeagueTableAsync(selectedSeasonNumber.Value);
                var season = seasons?.FirstOrDefault(s => s.SeasonNumber == selectedSeasonNumber.Value);
                selectedSeasonName = season?.SeasonName ?? $"Season {selectedSeasonNumber}";
            }
        }

        private BadgeStyle GetPositionBadgeStyle(int position)
        {
            return position switch
            {
                1 => BadgeStyle.Success,
                <= 4 => BadgeStyle.Info,
                <= 6 => BadgeStyle.Warning,
                >= 18 => BadgeStyle.Danger,
                _ => BadgeStyle.Secondary
            };
        }

    }
}