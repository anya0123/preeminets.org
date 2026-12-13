{**
 * plugins/themes/preeminent/templates/frontend/pages/error.tpl
 *
 * Archive.org-styled error panel.
 *}
{include file="frontend/components/header.tpl"}

<div class="page page_error archive_doc_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey=$pageTitle}
	<div class="archive_empty_panel">
		<h1>{translate key=$pageTitle}</h1>
		<div class="description archive_prose">
			{translate key=$errorMsg params=$errorParams}
		</div>
		<div class="archive_empty_actions">
			{if $backLink}
				<a class="preeminent_btn_primary" href="{$backLink}">{translate key=$backLinkLabel}</a>
			{/if}
			<a class="preeminent_btn_secondary" href="{url press="index" page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">Archive Home</a>
			<a class="preeminent_btn_secondary" href="{url press="index" page="search"}">Search Archive</a>
		</div>
	</div>
</div>

{include file="frontend/components/footer.tpl"}
