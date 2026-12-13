{**
 * plugins/themes/preeminent/templates/frontend/pages/index.tpl
 *
 * Internet Archive-inspired press collection homepage.
 *}
{include file="frontend/components/header.tpl"}

<div class="page page_homepage archive_collection_page">

	<section class="archive_collection_masthead">
		<div class="archive_collection_masthead_top">
			{if $displayPageHeaderLogo}
				<div class="archive_collection_emblem">
					<img src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}" width="{$displayPageHeaderLogo.width|escape}" height="{$displayPageHeaderLogo.height|escape}" alt="{$displayPageHeaderLogo.altText|escape|default:$currentContext->getLocalizedName()|escape}" />
				</div>
			{/if}
			<div class="archive_collection_heading">
				<div class="archive_collection_meta">
					<a href="{url press="index" page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}" class="archive_breadcrumb_chip">← All Collections</a>
					<span class="archive_code_pill">{$currentContext->getPath()|upper|escape}</span>
					<span class="archive_items_pill{if $archivePressItemCount > 0} has_items{/if}">
						{if $archivePressItemCount == 1}1 ITEM{elseif $archivePressItemCount > 1}{$archivePressItemCount} ITEMS{else}0 ITEMS{/if}
					</span>
				</div>
				<h1>{$currentContext->getLocalizedName()|escape}</h1>
			</div>
		</div>

		{capture name="collectionSearchUrl"}{url page="search" op="search" escape=false}{/capture}
		<form class="archive_collection_search_bar" action="{$smarty.capture.collectionSearchUrl|strtok:"?"|escape}" method="get" role="search">
			<span class="archive_inline_icon" aria-hidden="true">
				<svg viewBox="0 0 20 20" width="15" height="15"><path fill="currentColor" d="M8.5 2a6.5 6.5 0 0 1 5.18 10.43l4.44 4.45-1.24 1.24-4.45-4.44A6.5 6.5 0 1 1 8.5 2zm0 1.8a4.7 4.7 0 1 0 0 9.4 4.7 4.7 0 0 0 0-9.4z"/></svg>
			</span>
			<input type="search" name="query" value="" placeholder="{translate|escape key="plugins.themes.preeminent.press.searchPlaceholder"}" aria-label="{translate|escape key="common.searchQuery"}" />
			<button type="submit">{translate key="plugins.themes.preeminent.portal.searchGo"}</button>
		</form>

		<div class="preeminent_press_actions">
			<a class="preeminent_btn_primary" href="{url page="catalog"}">
				<svg viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M4 2.5A1.5 1.5 0 0 0 2.5 4v12A1.5 1.5 0 0 0 4 17.5h12.5V16H4.25a.75.75 0 0 1 0-1.5H17V2.5H4zm2 3h8v1.5H6V5.5zm0 3h6V10H6V8.5z"/></svg>
				{translate key="plugins.themes.preeminent.press.exploreCatalog"}
			</a>
			<a class="preeminent_btn_secondary" href="{url page="about" op="submissions"}">
				<svg viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M9 13V6.4L6.7 8.7 5.3 7.3 10 2.6l4.7 4.7-1.4 1.4L11 6.4V13H9zm-5 2v2h12v-2h2v3a1 1 0 0 1-1 1H3a1 1 0 0 1-1-1v-3h2z"/></svg>
				{translate key="plugins.themes.preeminent.press.submitWork"}
			</a>
			<a class="preeminent_btn_secondary" href="{url page="about"}">
				<svg viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M10 2a8 8 0 1 0 0 16 8 8 0 0 0 0-16zm0 3.5a1 1 0 1 1 0 2 1 1 0 0 1 0-2zM8.75 9h2.25v5.5h-2.25V9z"/></svg>
				{translate key="plugins.themes.preeminent.press.aboutPress"}
			</a>
			<a class="preeminent_btn_secondary" href="{url page="about" op="contact"}">
				<svg viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M2.5 4.5A1.5 1.5 0 0 1 4 3h12a1.5 1.5 0 0 1 1.5 1.5v11A1.5 1.5 0 0 1 16 17H4a1.5 1.5 0 0 1-1.5-1.5v-11zm1.8 1.2L10 9.8l5.7-4.1H4.3zm-.3 1.9V15h12V7.6l-5.5 3.9a.9.9 0 0 1-1 0L4 7.6z"/></svg>
				Contact
			</a>
		</div>
	</section>

	{if $highlights->count()}
		{include file="frontend/components/highlights.tpl" highlights=$highlights}
	{/if}

	{if $activeTheme && !$activeTheme->getOption('useHomepageImageAsHeader') && $homepageImage}
		<div class="homepage_image">
			<img src="{$publicFilesDir}/{$homepageImage.uploadName|escape:"url"}" alt="{$homepageImageAltText|escape}">
		</div>
	{/if}

	{if $activeTheme && $activeTheme->getOption('showDescriptionInPressIndex') && $currentContext->getLocalizedData('description')}
		<section class="homepage_about archive_about_excerpt">
			<a id="homepageAbout"></a>
			<h2>{translate key="about.aboutContext"}</h2>
			<div class="archive_prose">
				{$currentContext->getLocalizedData('description')}
			</div>
		</section>
	{/if}

	{if !empty($featuredMonographs)}
		{include file="frontend/components/monographList.tpl" monographs=$featuredMonographs titleKey="catalog.featured" authorUserGroups=$authorUserGroups}
	{/if}

	{if !empty($newReleases)}
		{include file="frontend/components/monographList.tpl" monographs=$newReleases titleKey="catalog.newReleases" authorUserGroups=$authorUserGroups}
	{/if}

	{if empty($featuredMonographs) && empty($newReleases)}
		<section class="archive_empty_panel archive_empty_compact">
			<h2>Collection Shelf Ready for Forthcoming Monographs</h2>
			<p>No published volumes are listed in <strong>{$currentContext->getLocalizedName()|escape}</strong> yet. Authors are invited to submit manuscripts for peer review, or readers can browse published titles across the full archive.</p>
			<div class="archive_empty_actions">
				<a class="preeminent_btn_primary" href="{url page="about" op="submissions"}">Submit Manuscript</a>
				<a class="preeminent_btn_secondary" href="{url press="index" page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}#presses-directory">Explore All 15 Collections</a>
			</div>
		</section>
	{/if}

	{include file="frontend/objects/announcements_list.tpl" numAnnouncements=$numAnnouncementsHomepage}

	{if $additionalHomeContent}
		<div class="additional_content archive_prose">
			{$additionalHomeContent}
		</div>
	{/if}

</div>
{include file="frontend/components/footer.tpl"}
