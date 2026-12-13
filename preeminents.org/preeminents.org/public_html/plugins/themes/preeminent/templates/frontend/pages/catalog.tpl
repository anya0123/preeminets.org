{**
 * plugins/themes/preeminent/templates/frontend/pages/catalog.tpl
 *
 * Archive.org-style catalog page with Grid / List view toggle and empty-state guidance.
 *}
{include file="frontend/components/header.tpl" pageTitle="navigation.catalog"}

<div class="page page_catalog archive_catalog_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="navigation.catalog"}

	<div class="archive_catalog_header">
		<div>
			<h1>{translate key="navigation.catalog"}</h1>
			<div class="monograph_count">
				{if $total == 1}1 Title{else}{$total|intval} Titles{/if}
			</div>
		</div>

		{if $publishedSubmissions|@count}
			<div class="archive_view_toggle" role="group" aria-label="Catalog view mode">
				<button type="button" class="archive_view_btn is-active" data-view-mode="grid" aria-pressed="true" title="Grid view">
					<svg viewBox="0 0 20 20" width="13" height="13" aria-hidden="true"><path fill="currentColor" d="M3 3h6v6H3V3zm8 0h6v6h-6V3zM3 11h6v6H3v-6zm8 0h6v6h-6v-6z"/></svg>
					Grid
				</button>
				<button type="button" class="archive_view_btn" data-view-mode="list" aria-pressed="false" title="List view">
					<svg viewBox="0 0 20 20" width="13" height="13" aria-hidden="true"><path fill="currentColor" d="M3 4.5h14v2H3v-2zm0 4.5h14v2H3V9zm0 4.5h14v2H3v-2z"/></svg>
					List
				</button>
			</div>
		{/if}
	</div>

	{if $activeTheme && $activeTheme->getOption('showCatalogSeriesListing') && $contextSeries|@count > 1}
		<nav class="pkp_series_nav_menu archive_pill_nav" role="navigation" aria-label="{translate key="series.series"}">
			<span class="archive_pill_nav_label">{translate key="series.series"}:</span>
			<ul>
				{foreach name="seriesListLoop" from=$contextSeries item=series}
					<li class="series_{$series->getId()}">
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="catalog" op="series" path=$series->getPath()|escape}">{$series->getLocalizedTitle()|escape}</a>
					</li>
				{/foreach}
			</ul>
		</nav>
	{/if}

	{if !$publishedSubmissions|@count}
		<div class="archive_empty_panel">
			<svg viewBox="0 0 20 20" width="36" height="36" aria-hidden="true"><path fill="currentColor" d="M4 2.5A1.5 1.5 0 0 0 2.5 4v12A1.5 1.5 0 0 0 4 17.5h12.5V16H4.25a.75.75 0 0 1 0-1.5H17V2.5H4zm2 3h8v1.5H6V5.5zm0 3h6V10H6V8.5z"/></svg>
			<h2>{translate key="catalog.category.heading"}</h2>
			<p>{translate key="catalog.noTitles"}</p>
			<div class="archive_empty_actions">
				<a class="preeminent_btn_primary" href="{url page="about" op="submissions"}">Submit a Monograph</a>
				<a class="preeminent_btn_secondary" href="{url press="index" page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">Explore All Collections</a>
			</div>
		</div>
	{else}
		<div class="archive_catalog_container" id="archiveCatalogView">
			{include file="frontend/components/monographList.tpl" monographs=$publishedSubmissions featured=$featuredMonographIds authorUserGroups=$authorUserGroups}
		</div>

		{if $prevPage > 1}
			{capture assign=prevUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="catalog" op="page" path=$prevPage}{/capture}
		{elseif $prevPage === 1}
			{capture assign=prevUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="catalog"}{/capture}
		{/if}
		{if $nextPage}
			{capture assign=nextUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="catalog" op="page" path=$nextPage}{/capture}
		{/if}
		{include
			file="frontend/components/pagination.tpl"
			prevUrl=$prevUrl
			nextUrl=$nextUrl
			showingStart=$showingStart
			showingEnd=$showingEnd
			total=$total
		}
	{/if}

</div>

{include file="frontend/components/footer.tpl"}
