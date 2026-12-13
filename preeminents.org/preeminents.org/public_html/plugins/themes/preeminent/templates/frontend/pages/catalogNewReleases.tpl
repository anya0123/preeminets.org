{**
 * plugins/themes/preeminent/templates/frontend/pages/catalogNewReleases.tpl
 *
 * Archive.org-style New Releases listing with Grid / List toggle.
 *}
{include file="frontend/components/header.tpl" pageTitle="catalog.newReleases"}

<div class="page page_catalog_new_releases archive_catalog_page">
	{include file="frontend/components/breadcrumbs_catalog.tpl" type="new" currentTitleKey="catalog.newReleases"}

	<div class="archive_catalog_header">
		<div>
			<h1>{translate key="catalog.newReleases"}</h1>
			<div class="monograph_count">
				{assign var=releaseCount value=$publishedSubmissions|@count}
				{if $releaseCount == 1}1 Title{else}{$releaseCount|intval} Titles{/if}
			</div>
		</div>

		{if $publishedSubmissions|@count}
			<div class="archive_view_toggle" role="group" aria-label="New releases view mode">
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

	{if empty($publishedSubmissions)}
		<div class="archive_empty_panel">
			<p>{translate key="catalog.noTitlesNew"}</p>
			<div class="archive_empty_actions">
				<a class="preeminent_btn_secondary" href="{url page="catalog"}">Browse Full Catalog</a>
			</div>
		</div>
	{else}
		<div class="archive_catalog_container" id="archiveCatalogView">
			{include file="frontend/components/monographList.tpl" monographs=$publishedSubmissions authorUserGroups=$authorUserGroups}
		</div>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
