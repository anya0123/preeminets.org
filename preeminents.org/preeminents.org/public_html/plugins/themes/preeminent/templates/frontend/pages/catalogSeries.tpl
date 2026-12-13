{**
 * plugins/themes/preeminent/templates/frontend/pages/catalogSeries.tpl
 *
 * Archive.org-style Series catalog page.
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$series->getLocalizedTitle()|escape}

<div class="page page_catalog_series archive_catalog_page">
	{include file="frontend/components/breadcrumbs_catalog.tpl" type="series" currentTitle=$series->getLocalizedTitle()}

	<div class="archive_catalog_header">
		<div>
			<div class="archive_collection_meta" style="margin-bottom: 6px;">
				<span class="archive_code_pill">SERIES</span>
				{if $series->getOnlineISSN()}
					<span class="archive_code_pill">eISSN {$series->getOnlineISSN()|escape}</span>
				{/if}
				{if $series->getPrintISSN()}
					<span class="archive_code_pill">ISSN {$series->getPrintISSN()|escape}</span>
				{/if}
			</div>
			<h1>{$series->getLocalizedTitle()|escape}</h1>
			<div class="monograph_count">
				{if $total == 1}1 Title{else}{$total|intval} Titles{/if}
			</div>
		</div>

		{if !empty($publishedSubmissions)}
			<div class="archive_view_toggle" role="group" aria-label="Series view mode">
				<button type="button" class="archive_view_btn is-active" data-view-mode="grid" aria-pressed="true">
					<svg viewBox="0 0 20 20" width="13" height="13" aria-hidden="true"><path fill="currentColor" d="M3 3h6v6H3V3zm8 0h6v6h-6V3zM3 11h6v6H3v-6zm8 0h6v6h-6v-6z"/></svg>
					Grid
				</button>
				<button type="button" class="archive_view_btn" data-view-mode="list" aria-pressed="false">
					<svg viewBox="0 0 20 20" width="13" height="13" aria-hidden="true"><path fill="currentColor" d="M3 4.5h14v2H3v-2zm0 4.5h14v2H3V9zm0 4.5h14v2H3v-2z"/></svg>
					List
				</button>
			</div>
		{/if}
	</div>

	{assign var="image" value=$series->getImage()}
	{assign var="description" value=$series->getLocalizedDescription()|strip_unsafe_html}
	{if $image || $description}
		<div class="archive_subpage_intro{if $image} has_image{/if}">
			{if $image}
				<div class="archive_subpage_cover">
					<img src="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="catalog" op="thumbnail" type="series" id=$series->getId()}" alt="{$series->getLocalizedTitle()|escape}" />
				</div>
			{/if}
			{if $description}
				<div class="archive_prose">
					{$description}
				</div>
			{/if}
		</div>
	{/if}

	{if empty($publishedSubmissions)}
		<div class="archive_empty_panel">
			<h2>{translate key="catalog.category.heading"}</h2>
			<p>{translate key="catalog.noTitles"}</p>
			<div class="archive_empty_actions">
				<a class="preeminent_btn_secondary" href="{url page="catalog"}">Browse Press Catalog</a>
			</div>
		</div>
	{else}
		<div class="archive_catalog_container" id="archiveCatalogView">
			{if !empty($newReleasesMonographs)}
				{include file="frontend/components/monographList.tpl" monographs=$newReleasesMonographs titleKey="catalog.newReleases" authorUserGroups=$authorUserGroups}
			{/if}

			{include file="frontend/components/monographList.tpl" monographs=$publishedSubmissions featured=$featuredMonographIds titleKey="catalog.category.heading" authorUserGroups=$authorUserGroups}
		</div>

		{if $prevPage > 1}
			{capture assign=prevUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="catalog" op="series" path=$series->getPath()|to_array:$prevPage}{/capture}
		{elseif $prevPage === 1}
			{capture assign=prevUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="catalog" op="series" path=$series->getPath()}{/capture}
		{/if}
		{if $nextPage}
			{capture assign=nextUrl}{url router=PKP\core\PKPApplication::ROUTE_PAGE page="catalog" op="series" path=$series->getPath()|to_array:$nextPage}{/capture}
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
