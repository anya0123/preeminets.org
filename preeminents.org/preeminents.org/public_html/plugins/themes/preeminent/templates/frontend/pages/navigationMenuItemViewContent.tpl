{**
 * plugins/themes/preeminent/templates/frontend/pages/navigationMenuItemViewContent.tpl
 *
 * Archive.org-styled custom navigation page view.
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$title}

<div class="page archive_doc_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitle=$title}
	<div class="archive_doc_header">
		<h1 class="page_title">{$title|escape}</h1>
	</div>
	<div class="archive_prose">
		{$content}
	</div>
</div>

{include file="frontend/components/footer.tpl"}
