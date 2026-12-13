{**
 * plugins/themes/preeminent/templates/frontend/pages/aboutThisPublishingSystem.tpl
 *
 * Archive.org-styled publishing platform information page.
 *}
{include file="frontend/components/header.tpl" pageTitle="about.aboutSoftware"}

<div class="page page_about_publishing_system archive_doc_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="about.aboutSoftware"}

	<div class="archive_doc_header">
		<h1>{translate key="about.aboutSoftware"}</h1>
		<p class="archive_doc_subtitle">Preeminent Digital Archive &amp; Open Monograph Press Infrastructure</p>
	</div>

	<div class="archive_prose">
		<p>
			{if $currentContext}
				{translate key="about.aboutOMPPress" ompVersion=$appVersion contactUrl=$contactUrl}
			{else}
				{translate key="about.aboutOMPSite" ompVersion=$appVersion}
			{/if}
		</p>
	</div>

	<div class="archive_doc_footer_bar">
		<a class="preeminent_btn_primary" href="{url press="index" page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">Archive Home</a>
		<a class="preeminent_btn_secondary" href="{url press="index" page="search"}">Search Archive</a>
	</div>
</div>

{include file="frontend/components/footer.tpl"}
