{**
 * plugins/themes/preeminent/templates/frontend/pages/announcements.tpl
 *
 * Archive.org-styled Announcements bulletin page.
 *}
{include file="frontend/components/header.tpl" pageTitle="announcement.announcements"}

<div class="page page_announcements archive_doc_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="announcement.announcements"}

	<div class="archive_doc_header">
		<h1>
			{translate key="announcement.announcements"}
			{include file="frontend/components/editLink.tpl" page="management" op="settings" path="announcements" anchor="announcements" sectionTitleKey="announcement.announcements"}
		</h1>
		{if $currentContext}
			<p class="archive_doc_subtitle">Official dispatches and calls for monographs from {$currentContext->getLocalizedName()|escape}</p>
		{/if}
	</div>

	{if $announcementsIntroduction}
		<div class="archive_prose">
			{$announcementsIntroduction}
		</div>
	{/if}

	{if $announcements && count($announcements)}
		{include file="frontend/components/announcements.tpl"}
	{else}
		<div class="archive_empty_panel">
			<p>No announcements have been posted for this collection yet.</p>
			<div class="archive_empty_actions">
				<a class="preeminent_btn_primary" href="{url page="catalog"}">Browse Catalog</a>
				<a class="preeminent_btn_secondary" href="{url page="about" op="submissions"}">Submission Guidelines</a>
			</div>
		</div>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
