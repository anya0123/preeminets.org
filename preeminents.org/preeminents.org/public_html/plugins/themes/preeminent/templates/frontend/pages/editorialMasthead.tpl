{**
 * plugins/themes/preeminent/templates/frontend/pages/editorialMasthead.tpl
 *
 * Archive.org-styled Editorial Masthead page with graceful governance card when empty.
 *}
{include file="frontend/components/header.tpl" pageTitle="common.editorialMasthead"}

<div class="page page_masthead archive_doc_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="common.editorialMasthead"}

	<div class="archive_doc_header">
		<h1>{translate key="common.editorialMasthead"}</h1>
		{if $currentContext}
			<p class="archive_doc_subtitle">{$currentContext->getLocalizedName()|escape}</p>
		{/if}
	</div>

	{assign var="hasMastheadMembers" value=false}
	{foreach from=$mastheadRoles item="mastheadRole"}
		{if array_key_exists($mastheadRole->id, $mastheadUsers)}
			{assign var="hasMastheadMembers" value=true}
			{break}
		{/if}
	{/foreach}

	{if $hasMastheadMembers}
		{foreach from=$mastheadRoles item="mastheadRole"}
			{if array_key_exists($mastheadRole->id, $mastheadUsers)}
				<section class="archive_doc_section">
					<h2>{$mastheadRole->getLocalizedData('name')|escape}</h2>
					<ul class="user_listing archive_person_grid" role="list">
						{foreach from=$mastheadUsers[$mastheadRole->id] item="mastheadUser"}
							<li class="archive_person_card">
								{strip}
									{if !empty($mastheadUser['dateStart'])}
										<span class="date_start">{translate key="common.fromUntil" from=$mastheadUser['dateStart'] until=""}</span>
									{/if}
									<span class="name">
										{$mastheadUser['user']->getFullName()|escape}
										{if $mastheadUser['user']->getData('orcid') && $mastheadUser['user']->hasVerifiedOrcid()}
											<span class="orcid">
												<a href="{$mastheadUser['user']->getData('orcid')|escape}" target="_blank" aria-label="{translate key="common.editorialHistory.page.orcidLink" name=$mastheadUser['user']->getFullName()|escape}">
													{$orcidIcon}
												</a>
											</span>
										{/if}
									</span>
									{if !empty($mastheadUser['user']->getLocalizedData('affiliation'))}
										<span class="affiliation">{$mastheadUser['user']->getLocalizedData('affiliation')|escape}</span>
									{/if}
								{/strip}
							</li>
						{/foreach}
					</ul>
				</section>
			{/if}
		{/foreach}
	{else}
		<div class="archive_callout_card">
			<div class="archive_callout_text">
				<strong>Editorial Oversight &amp; Peer Review Governance</strong>
				<p>
					{if $currentContext}
						<strong>{$currentContext->getLocalizedName()|escape}</strong> operates under the editorial oversight of <strong>Preeminent Welfare Society (R) India</strong> using rigorous Double-Blind Peer Review standards.
					{else}
						All collections operate under the editorial oversight of <strong>Preeminent Welfare Society (R) India</strong>.
					{/if}
				</p>
			</div>
			<div class="archive_callout_actions">
				{if $currentContext}
					<a class="preeminent_btn_primary" href="{url page="about" op="contact"}">Contact Principal Editor</a>
					<a class="preeminent_btn_secondary" href="{url page="about"}">About Press</a>
				{/if}
			</div>
		</div>
	{/if}

	<div class="archive_doc_note">
		{capture assign=editorialHistoryUrl}{url page="about" op="editorialHistory" router=\PKP\core\PKPApplication::ROUTE_PAGE}{/capture}
		{translate key="about.editorialMasthead.linkToEditorialHistory" url=$editorialHistoryUrl}
	</div>

	{if $reviewers && $reviewers->count()}
		<section class="archive_doc_section">
			<h2>{translate key="common.editorialMasthead.peerReviewers"}</h2>
			<p class="archive_muted_note">{translate key="common.editorialMasthead.peerReviewers.description" year=$previousYear}</p>
			<ul class="user_listing archive_person_grid" role="list">
				{foreach from=$reviewers item="reviewer"}
					<li class="archive_person_card">
						{strip}
							<span class="name">
								{$reviewer->getFullName()|escape}
								{if $reviewer->getData('orcid') && $reviewer->getData('orcidAccessToken')}
									<span class="orcid">
										<a href="{$reviewer->getData('orcid')|escape}" target="_blank" aria-label="{translate key="common.editorialHistory.page.orcidLink" name=$reviewer->getFullName()|escape}">
											{$orcidIcon}
										</a>
									</span>
								{/if}
							</span>
							{if !empty($reviewer->getLocalizedData('affiliation'))}
								<span class="affiliation">{$reviewer->getLocalizedData('affiliation')|escape}</span>
							{/if}
						{/strip}
					</li>
				{/foreach}
			</ul>
		</section>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
