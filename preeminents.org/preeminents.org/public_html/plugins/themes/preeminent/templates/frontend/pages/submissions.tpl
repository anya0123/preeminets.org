{**
 * plugins/themes/preeminent/templates/frontend/pages/submissions.tpl
 *
 * Archive.org-styled Submissions & Author Guidelines page.
 *}
{include file="frontend/components/header.tpl" pageTitle="about.submissions"}

<div class="page page_submissions archive_doc_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="about.submissions"}

	<div class="archive_doc_header">
		<h1>{translate key="about.submissions"}</h1>
		{if $currentContext}
			<p class="archive_doc_subtitle">Submit an open-access monograph or scholarly manuscript to {$currentContext->getLocalizedName()|escape}</p>
		{/if}
	</div>

	<div class="archive_callout_card {if $currentContext->getData('disableSubmissions')}is_closed{/if}">
		{if $currentContext->getData('disableSubmissions')}
			<div class="archive_callout_text">
				<strong>Submissions Currently Closed</strong>
				<p>{translate key="author.submit.notAccepting"}</p>
			</div>
		{else}
			<div class="archive_callout_text">
				<strong>Ready to submit your manuscript?</strong>
				<p>
					{if $isUserLoggedIn}
						{capture assign="newSubmission"}<a href="{url page="submission"}">{translate key="about.onlineSubmissions.newSubmission"}</a>{/capture}
						{capture assign="viewSubmissions"}<a href="{url page="submissions"}">{translate key="about.onlineSubmissions.viewSubmissions"}</a>{/capture}
						{translate key="about.onlineSubmissions.submissionActions" newSubmission=$newSubmission viewSubmissions=$viewSubmissions}
					{else}
						Registration or sign-in is required to submit manuscripts and track peer review online.
					{/if}
				</p>
			</div>
			<div class="archive_callout_actions">
				{if $isUserLoggedIn}
					<a class="preeminent_btn_primary" href="{url page="submission"}">Make a New Submission</a>
					<a class="preeminent_btn_secondary" href="{url page="submissions"}">View My Submissions</a>
				{else}
					<a class="preeminent_btn_primary" href="{url page="login"}">Sign In to Submit</a>
					<a class="preeminent_btn_secondary" href="{url page="user" op="register"}">Create Account</a>
				{/if}
			</div>
		{/if}
	</div>

	{if $currentContext->getLocalizedData('authorGuidelines')}
		<section class="archive_doc_section author_guidelines" id="authorGuidelines">
			<h2>
				{translate key="about.authorGuidelines"}
				{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.authorGuidelines"}
			</h2>
			<div class="archive_prose">
				{$currentContext->getLocalizedData('authorGuidelines')}
			</div>
		</section>
	{/if}

	{if $submissionChecklist}
		<section class="archive_doc_section submission_checklist">
			<h2>
				{translate key="about.submissionPreparationChecklist"}
				{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/instructions" sectionTitleKey="about.submissionPreparationChecklist"}
			</h2>
			<div class="archive_prose archive_checklist_box">
				{$submissionChecklist}
			</div>
		</section>
	{/if}

	{if isset($submissionChecklistAfterContent)}
		{$submissionChecklistAfterContent}
	{/if}

	{if $currentContext->getLocalizedData('copyrightNotice')}
		<section class="archive_doc_section copyright_notice">
			<h2>
				{translate key="about.copyrightNotice"}
				{include file="frontend/components/editLink.tpl" page="management" op="settings" path="workflow" anchor="submission/authorGuidelines" sectionTitleKey="about.copyrightNotice"}
			</h2>
			<div class="archive_prose">
				{$currentContext->getLocalizedData('copyrightNotice')}
			</div>
		</section>
	{/if}

	{if $currentContext->getLocalizedData('privacyStatement')}
		<section class="archive_doc_section privacy_statement" id="privacyStatement">
			<h2>
				{translate key="about.privacyStatement"}
				{include file="frontend/components/editLink.tpl" page="management" op="settings" path="website" anchor="setup/privacy" sectionTitleKey="about.privacyStatement"}
			</h2>
			<div class="archive_prose">
				{$currentContext->getLocalizedData('privacyStatement')}
			</div>
		</section>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
