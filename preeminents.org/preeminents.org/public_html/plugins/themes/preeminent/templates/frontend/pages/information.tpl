{**
 * plugins/themes/preeminent/templates/frontend/pages/information.tpl
 *
 * Archive.org-styled Information page (For Readers, Authors, Librarians).
 *}
{if !$contentOnly}
	{include file="frontend/components/header.tpl" pageTitle=$pageTitle}
{/if}

<div class="page page_information archive_doc_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey=$pageTitle}

	<div class="archive_doc_header">
		<h1>
			{translate key=$pageTitle}
			{include file="frontend/components/editLink.tpl" page="management" op="settings" path="website" anchor="setup/information" sectionTitleKey="manager.website.information"}
		</h1>
		{if $currentContext}
			<p class="archive_doc_subtitle">{$currentContext->getLocalizedName()|escape}</p>
		{/if}
	</div>

	<div class="description archive_prose">
		{$content}
	</div>

	{if $currentContext}
		<div class="archive_doc_footer_bar">
			<a class="preeminent_btn_primary" href="{url page="catalog"}">Browse Collection</a>
			<a class="preeminent_btn_secondary" href="{url page="about" op="submissions"}">Submissions</a>
			<a class="preeminent_btn_secondary" href="{url page="about" op="contact"}">Contact</a>
		</div>
	{/if}
</div>

{if !$contentOnly}
	{include file="frontend/components/footer.tpl"}
{/if}
