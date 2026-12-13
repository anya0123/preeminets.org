{**
 * plugins/themes/preeminent/templates/frontend/pages/privacy.tpl
 *
 * Archive.org-styled Privacy Statement page with institutional balance.
 *}
{include file="frontend/components/header.tpl" pageTitle="manager.setup.privacyStatement"}

<div class="page page_privacy archive_doc_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="manager.setup.privacyStatement"}

	<div class="archive_doc_header">
		<h1>{translate key="manager.setup.privacyStatement"}</h1>
		{if $currentContext}
			<p class="archive_doc_subtitle">{$currentContext->getLocalizedName()|escape}</p>
		{/if}
	</div>

	<div class="archive_prose">
		{$privacyStatement}
	</div>

	<div class="archive_doc_footer_bar">
		{if $currentContext}
			<a class="preeminent_btn_secondary" href="{url page="about"}">About This Collection</a>
			<a class="preeminent_btn_secondary" href="{url page="about" op="contact"}">Contact Editorial Office</a>
		{else}
			<a class="preeminent_btn_secondary" href="{url press="index" page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">Archive Home</a>
		{/if}
	</div>
</div>

{include file="frontend/components/footer.tpl"}
