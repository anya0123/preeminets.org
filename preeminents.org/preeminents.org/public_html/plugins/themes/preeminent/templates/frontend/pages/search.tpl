{**
 * plugins/themes/preeminent/templates/frontend/pages/search.tpl
 *
 * Archive.org-style Search page with top query bar, scope pill, Grid/List toggle,
 * and helpful archive collection discovery when empty or zero matches.
 *}
{include file="frontend/components/header.tpl" pageTitle="common.search"}

<div class="page page_search archive_search_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="common.search"}

	<div class="archive_search_header">
		<div>
			<div class="archive_collection_meta" style="margin-bottom: 6px;">
				{if $currentContext}
					<span class="archive_code_pill">SCOPE: {$currentContext->getPath()|upper|escape}</span>
					<a href="{url press="index" page="search" op="search" query=$searchQuery}" class="archive_scope_switch">Search all 15 collections →</a>
				{else}
					<span class="archive_code_pill">SCOPE: FULL ARCHIVE (15 COLLECTIONS)</span>
				{/if}
			</div>
			<h1>{translate key="common.search"}</h1>
		</div>

		{if $searchQuery != '' && $results->getCount() > 0}
			{assign var=resultCount value=$results->getCount()}
			<div class="archive_search_toolbar_right">
				<span class="archive_items_pill has_items">{if $resultCount == 1}1 TITLE{else}{$resultCount|intval} TITLES{/if}</span>
				<div class="archive_view_toggle" role="group" aria-label="Search result view mode">
					<button type="button" class="archive_view_btn is-active" data-view-mode="grid" aria-pressed="true">
						<svg viewBox="0 0 20 20" width="13" height="13" aria-hidden="true"><path fill="currentColor" d="M3 3h6v6H3V3zm8 0h6v6h-6V3zM3 11h6v6H3v-6zm8 0h6v6h-6v-6z"/></svg>
						Grid
					</button>
					<button type="button" class="archive_view_btn" data-view-mode="list" aria-pressed="false">
						<svg viewBox="0 0 20 20" width="13" height="13" aria-hidden="true"><path fill="currentColor" d="M3 4.5h14v2H3v-2zm0 4.5h14v2H3V9zm0 4.5h14v2H3v-2z"/></svg>
						List
					</button>
				</div>
			</div>
		{/if}
	</div>

	<div class="archive_search_box_panel">
		{include file="frontend/components/searchForm_simple.tpl"}
		<div class="archive_search_suggestions">
			<span>Try:</span>
			<a href="{url page="search" op="search" query="Kahanilok"}">Kahanilok</a>
			<a href="{url page="search" op="search" query="Mahayuddh"}">Mahayuddh</a>
			<a href="{url page="search" op="search" query="Rubberband"}">Rubberband</a>
			<a href="{url page="search" op="search" query="Story"}">Story</a>
		</div>
	</div>

	{if $searchQuery == ''}
		<div class="archive_search_explore">
			<h2>Browse Archive Collections</h2>
			<p class="archive_muted_note">Enter a keyword above, or explore one of the digital publishing collections below.</p>
			{if !empty($archiveAllPresses)}
				<div class="archive_quick_collections">
					{foreach from=$archiveAllPresses item=browsePress}
						<a href="{url press=$browsePress->getPath()}" class="archive_quick_collection_chip">
							<span class="archive_code_pill">{$browsePress->getPath()|upper|escape}</span>
							<span>{$browsePress->getLocalizedName()|escape}</span>
						</a>
					{/foreach}
				</div>
			{/if}
		</div>
	{elseif $results->getCount() == 0}
		<div class="archive_empty_panel" role="status">
			<svg viewBox="0 0 20 20" width="34" height="34" aria-hidden="true"><path fill="currentColor" d="M8.5 2a6.5 6.5 0 0 1 5.18 10.43l4.44 4.45-1.24 1.24-4.45-4.44A6.5 6.5 0 1 1 8.5 2zm0 1.8a4.7 4.7 0 1 0 0 9.4 4.7 4.7 0 0 0 0-9.4z"/></svg>
			<p>{translate key="catalog.noTitlesSearch" searchQuery=$searchQuery|escape}</p>
			<div class="archive_empty_actions">
				{if $currentContext}
					<a class="preeminent_btn_primary" href="{url press="index" page="search" op="search" query=$searchQuery}">Search All 15 Collections</a>
				{/if}
				<a class="preeminent_btn_secondary" href="{url press="pijc" page="catalog"}">Browse Published Books (PIJC)</a>
				<a class="preeminent_btn_secondary" href="{url press="index" page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">Archive Home</a>
			</div>
		</div>
	{else}
		<div class="search_results_banner" role="status">
			{if $results->getCount() > 1}
				{translate key="catalog.foundTitlesSearch" searchQuery=$searchQuery|escape number=$results->getCount()}
			{else}
				{translate key="catalog.foundTitleSearch" searchQuery=$searchQuery|escape}
			{/if}
		</div>

		<div class="archive_catalog_container" id="archiveCatalogView">
			<div class="cmp_monographs_list archive_shelf_block">
				<div class="archive_tile_grid">
					{iterate from=results item=result}
						{include file="frontend/objects/monograph_summary.tpl" monograph=$result.publishedSubmission press=$result.press heading="h2" authorUserGroups=$authorUserGroups}
					{/iterate}
				</div>
			</div>
		</div>

		<div class="cmp_pagination">
			{page_info iterator=$results}
			{page_links anchor="results" iterator=$results name="search" query=$searchQuery}
		</div>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
