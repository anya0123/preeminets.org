{**
 * plugins/themes/preeminent/templates/frontend/pages/about.tpl
 *
 * Archive.org-styled About the Press page with collection quick links.
 *}
{include file="frontend/components/header.tpl" pageTitle="about.aboutContext"}

<div class="page page_about archive_doc_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="about.aboutContext"}

	<div class="archive_doc_header">
		<h1>
			{translate key="about.aboutContext"}
			{include file="frontend/components/editLink.tpl" page="management" op="settings" path="context" anchor="masthead" sectionTitleKey="about.aboutContext"}
		</h1>
		{if $currentContext}
			<p class="archive_doc_subtitle">{$currentContext->getLocalizedName()|escape}</p>
		{/if}
	</div>

	<div class="archive_prose">
		{if $currentContext}
			{$currentContext->getLocalizedData('about')}
		{elseif $site}
			{$site->getLocalizedData('about')}
		{/if}
	</div>

	{if $currentContext}
		<div class="archive_doc_footer_bar">
			<a class="preeminent_btn_primary" href="{url page="catalog"}">Browse Collection Catalog</a>
			<a class="preeminent_btn_secondary" href="{url page="about" op="submissions"}">Submission Guidelines</a>
			<a class="preeminent_btn_secondary" href="{url page="about" op="contact"}">Editorial Contact</a>
		</div>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
