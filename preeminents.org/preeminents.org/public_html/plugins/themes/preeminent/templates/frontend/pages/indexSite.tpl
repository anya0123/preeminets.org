{**
 * plugins/themes/preeminent/templates/frontend/pages/indexSite.tpl
 *
 * Internet Archive-inspired digital library home: centered search box, crisp SVG media bar,
 * published texts shelf, filterable 15-collection grid, and institutional mission.
 *}
{include file="frontend/components/header.tpl"}

<div class="page_index_site archive_portal">

	{* Centered Archival Masthead & Global Search *}
	<section class="archive_masthead">
		<div class="archive_masthead_brand">
			{if $displayPageHeaderLogo}
				<div class="archive_masthead_logo">
					<img src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}" width="{$displayPageHeaderLogo.width|escape}" height="{$displayPageHeaderLogo.height|escape}" alt="{$displayPageHeaderLogo.altText|escape|default:$siteTitle|escape}" />
				</div>
			{/if}
			<span class="archive_eyebrow">{translate key="plugins.themes.preeminent.portal.eyebrow"}</span>
			<h1 class="archive_masthead_title">{$siteTitle|escape}</h1>
			<p class="archive_masthead_tagline">{translate key="plugins.themes.preeminent.portal.tagline"}</p>
		</div>

		{capture name="archiveSearchUrl"}{url press="index" page="search" op="search" escape=false}{/capture}
		<form class="archive_search_box" action="{$smarty.capture.archiveSearchUrl|strtok:"?"|escape}" method="get" role="search" aria-label="{translate|escape key="common.search"}">
			<span class="archive_search_icon" aria-hidden="true">
				<svg viewBox="0 0 20 20" width="16" height="16"><path fill="currentColor" d="M8.5 2a6.5 6.5 0 0 1 5.18 10.43l4.44 4.45-1.24 1.24-4.45-4.44A6.5 6.5 0 1 1 8.5 2zm0 1.8a4.7 4.7 0 1 0 0 9.4 4.7 4.7 0 0 0 0-9.4z"/></svg>
			</span>
			<input type="search" name="query" value="" placeholder="{translate|escape key="plugins.themes.preeminent.portal.searchPlaceholder"}" aria-label="{translate|escape key="common.searchQuery"}" />
			<button type="submit" class="archive_search_submit">{translate key="plugins.themes.preeminent.portal.searchGo"}</button>
		</form>

		<div class="archive_media_strip" role="navigation" aria-label="Archive media categories">
			<a href="#presses-directory" class="archive_media_btn is-active" data-filter-btn="all">
				<span class="archive_media_circle">
					<svg viewBox="0 0 20 20" width="18" height="18" aria-hidden="true"><path fill="currentColor" d="M10 2L2 6v1.5h16V6L10 2zm-6 7v6h2.5V9H4zm4.75 0v6h2.5V9h-2.5zM13.5 9v6H16V9h-2.5zM2 16.5V18h16v-1.5H2z"/></svg>
				</span>
				<span class="archive_media_label">All Collections</span>
				<span class="archive_media_count">{$presses|@count}</span>
			</a>
			<a href="#archive-texts" class="archive_media_btn">
				<span class="archive_media_circle">
					<svg viewBox="0 0 20 20" width="18" height="18" aria-hidden="true"><path fill="currentColor" d="M4 2.5A1.5 1.5 0 0 0 2.5 4v12A1.5 1.5 0 0 0 4 17.5h12.5V16H4.25a.75.75 0 0 1 0-1.5H17V2.5H4zm2 3h8v1.5H6V5.5zm0 3h6V10H6V8.5z"/></svg>
				</span>
				<span class="archive_media_label">Texts</span>
				<span class="archive_media_count">{$archiveTotalItems|default:0}</span>
			</a>
			<a href="#presses-directory" class="archive_media_btn" data-filter-btn="academic">
				<span class="archive_media_circle">
					<svg viewBox="0 0 20 20" width="18" height="18" aria-hidden="true"><path fill="currentColor" d="M10 2L1 6.5 10 11l7.5-3.75V13h1.5V6.5L10 2zM4 10.2V14c0 1.8 2.7 3.2 6 3.2s6-1.4 6-3.2v-3.8l-6 3-6-3z"/></svg>
				</span>
				<span class="archive_media_label">Academic</span>
				<span class="archive_media_count">{$archiveCategoryCounts.academic|default:0}</span>
			</a>
			<a href="#presses-directory" class="archive_media_btn" data-filter-btn="periodicals">
				<span class="archive_media_circle">
					<svg viewBox="0 0 20 20" width="18" height="18" aria-hidden="true"><path fill="currentColor" d="M2 4v11.5A1.5 1.5 0 0 0 3.5 17h13a1.5 1.5 0 0 0 1.5-1.5V6h-2v8.5H4V4H2zm4 2v8h8V6H6zm2 2h4v1.5H8V8zm0 3h4v1.5H8V11z"/></svg>
				</span>
				<span class="archive_media_label">Periodicals</span>
				<span class="archive_media_count">{$archiveCategoryCounts.periodicals|default:0}</span>
			</a>
			<a href="#presses-directory" class="archive_media_btn" data-filter-btn="stem">
				<span class="archive_media_circle">
					<svg viewBox="0 0 20 20" width="18" height="18" aria-hidden="true"><path fill="currentColor" d="M11.4 2l.4 1.8a6 6 0 0 1 1.6.9l1.7-.7 1.4 2.4-1.3 1.2c.1.5.1 1 .1 1.4s0 .9-.1 1.4l1.3 1.2-1.4 2.4-1.7-.7a6 6 0 0 1-1.6.9l-.4 1.8H8.6l-.4-1.8a6 6 0 0 1-1.6-.9l-1.7.7-1.4-2.4 1.3-1.2A6 6 0 0 1 4.7 9c0-.5 0-1 .1-1.4L3.5 6.4 4.9 4l1.7.7a6 6 0 0 1 1.6-.9L8.6 2h2.8zM10 6.5A2.5 2.5 0 1 0 10 11.5a2.5 2.5 0 0 0 0-5z"/></svg>
				</span>
				<span class="archive_media_label">STEM &amp; Kids</span>
				<span class="archive_media_count">{$archiveCategoryCounts.stem|default:0}</span>
			</a>
		</div>

		<div class="archive_stats_bar">
			<span><strong>{$presses|@count}</strong> Collections</span>
			<span class="archive_dot" aria-hidden="true">·</span>
			<span><strong>{$archiveTotalItems|default:0}</strong> Published Monographs</span>
			<span class="archive_dot" aria-hidden="true">·</span>
			<span>Open Access · Peer-Reviewed</span>
		</div>
	</section>

	{if $highlights->count()}
		{include file="frontend/components/highlights.tpl" highlights=$highlights}
	{/if}

	{* Published Monographs Shelf *}
	{if !empty($archivePublishedItems)}
		<section id="archive-texts" class="archive_items_shelf">
			<div class="archive_section_header">
				<h2>
					<svg viewBox="0 0 20 20" width="18" height="18" aria-hidden="true"><path fill="currentColor" d="M4 2.5A1.5 1.5 0 0 0 2.5 4v12A1.5 1.5 0 0 0 4 17.5h12.5V16H4.25a.75.75 0 0 1 0-1.5H17V2.5H4zm2 3h8v1.5H6V5.5zm0 3h6V10H6V8.5z"/></svg>
					{translate key="plugins.themes.preeminent.portal.textsTitle"}
					<span class="archive_count_pill">{$archiveTotalItems}</span>
				</h2>
				<a class="archive_section_more" href="{url press="pijc" page="catalog"}">View all texts →</a>
			</div>

			<div class="archive_tile_grid">
				{foreach from=$archivePublishedItems item=item}
					{include file="frontend/objects/monograph_summary.tpl" monograph=$item.monograph press=$item.press heading="h3" authorUserGroups=$archiveAuthorUserGroups}
				{/foreach}
			</div>
		</section>
	{/if}

	{include file="frontend/objects/announcements_list.tpl" numAnnouncements=$numAnnouncementsHomepage}

	{* Top Collections Grid (15 Presses) *}
	<section id="presses-directory" class="presses archive_collections_section">
		<div class="archive_collections_toolbar">
			<div class="archive_section_header">
				<h2>
					<svg viewBox="0 0 20 20" width="18" height="18" aria-hidden="true"><path fill="currentColor" d="M3 3h6v6H3V3zm8 0h6v6h-6V3zM3 11h6v6H3v-6zm8 0h6v6h-6v-6z"/></svg>
					{translate key="plugins.themes.preeminent.portal.collectionsTitle"}
					<span class="archive_count_pill" id="archiveVisibleCollectionCount">{$presses|@count}</span>
				</h2>
			</div>

			<div class="archive_filter_controls">
				<div class="archive_filter_tabs" role="tablist" aria-label="Filter collections by type">
					<button type="button" class="archive_tab is-active" data-filter-btn="all">All ({$presses|@count})</button>
					<button type="button" class="archive_tab" data-filter-btn="academic">Academic ({$archiveCategoryCounts.academic|default:0})</button>
					<button type="button" class="archive_tab" data-filter-btn="periodicals">Periodicals &amp; Comics ({$archiveCategoryCounts.periodicals|default:0})</button>
					<button type="button" class="archive_tab" data-filter-btn="stem">STEM &amp; Kids ({$archiveCategoryCounts.stem|default:0})</button>
					<button type="button" class="archive_tab" data-filter-btn="has-items">Published ({$archiveHasItemsPressCount|default:0})</button>
				</div>
				<div class="archive_collection_search">
					<svg viewBox="0 0 20 20" width="13" height="13" aria-hidden="true"><path fill="currentColor" d="M2 4h16l-6 7v5l-4-2v-3L2 4z"/></svg>
					<input type="search" id="archiveCollectionFilter" placeholder="{translate|escape key="plugins.themes.preeminent.portal.filterPlaceholder"}" aria-label="Filter collections" />
				</div>
			</div>
		</div>

		{if !$presses|@count}
			{translate key="site.noPresses"}
		{else}
			<ul class="archive_collection_grid" id="archiveCollectionGrid">
				{foreach from=$presses item=press}
					{assign var="pid" value=$press->getId()}
					{assign var="itemCount" value=$archivePressCounts[$pid]|default:0}
					{assign var="group" value=$archivePressCategories[$pid]|default:"academic"}
					{capture assign="url"}{url press=$press->getPath()}{/capture}
					{assign var="thumb" value=$press->getLocalizedData('pressThumbnail')}
					{assign var="description" value=$press->getLocalizedDescription()}
					<li class="archive_collection_tile{if $thumb} has_thumb{/if}" data-category="{$group|escape}" data-has-items="{if $itemCount > 0}1{else}0{/if}" data-search="{$press->getLocalizedName()|lower|escape} {$press->getPath()|lower|escape}">
						<a href="{$url}" class="archive_collection_thumb_link">
							<div class="archive_collection_thumb">
								{if $thumb}
									<img src="{$pressesFilesPath}{$pid}/{$thumb.uploadName|escape:"url"}"{if $thumb.altText} alt="{$thumb.altText|escape|default:''}"{else} alt="{$press->getLocalizedName()|escape}"{/if}>
								{else}
									<svg class="archive_placeholder_svg" viewBox="0 0 20 20" width="38" height="38" aria-hidden="true"><path fill="currentColor" d="M10 2L2 6v1.5h16V6L10 2zm-6 7v6h2.5V9H4zm4.75 0v6h2.5V9h-2.5zM13.5 9v6H16V9h-2.5zM2 16.5V18h16v-1.5H2z"/></svg>
								{/if}
							</div>
						</a>

						<div class="archive_collection_body">
							<div class="archive_collection_meta">
								<span class="archive_code_pill">{$press->getPath()|upper|escape}</span>
								<span class="archive_items_pill{if $itemCount > 0} has_items{/if}">
									{if $itemCount == 1}1 ITEM{elseif $itemCount > 1}{$itemCount} ITEMS{else}COLLECTION{/if}
								</span>
							</div>

							<h3>
								<a href="{$url}" rel="bookmark">
									{$press->getLocalizedName()|escape}
								</a>
							</h3>

							{if $description}
								<div class="description">
									{$description}
								</div>
							{/if}

							<div class="archive_collection_footer">
								<a href="{$url}" class="archive_collection_cta">
									{translate key="plugins.themes.preeminent.portal.exploreCollection"} →
								</a>
							</div>
						</div>
					</li>
				{/foreach}
			</ul>
			<p class="archive_empty_filter" id="archiveEmptyFilterMsg" hidden>No collections match the current filter.</p>
		{/if}
	</section>

	{* Institutional Mission Statement Below Collections *}
	{if $about}
		<section id="about-society" class="archive_about_box">
			<div class="archive_section_header">
				<h2>
					<svg viewBox="0 0 20 20" width="18" height="18" aria-hidden="true"><path fill="currentColor" d="M10 2a8 8 0 1 0 0 16 8 8 0 0 0 0-16zm0 3.5a1 1 0 1 1 0 2 1 1 0 0 1 0-2zM8.75 9h2.25v5.5h-2.25V9z"/></svg>
					{translate key="plugins.themes.preeminent.portal.aboutHeading"}
				</h2>
			</div>
			<div class="about_site">
				{$about}
			</div>
		</section>
	{/if}

</div>

{include file="frontend/components/footer.tpl"}
