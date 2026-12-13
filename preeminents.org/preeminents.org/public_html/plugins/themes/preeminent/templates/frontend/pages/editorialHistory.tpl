{**
 * plugins/themes/preeminent/templates/frontend/pages/editorialHistory.tpl
 *
 * Archive.org-styled Editorial History page with graceful empty state.
 *}
{include file="frontend/components/header.tpl" pageTitle="common.editorialHistory"}

<div class="page page_masthead archive_doc_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="common.editorialHistory"}

	<div class="archive_doc_header">
		<h1>{translate key="common.editorialHistory.page"}</h1>
		<p class="archive_doc_subtitle">{translate key="common.editorialHistory.page.description"}</p>
	</div>

	{assign var="hasHistoryMembers" value=false}
	{foreach from=$mastheadRoles item="mastheadRole"}
		{if array_key_exists($mastheadRole->id, $mastheadUsers)}
			{assign var="hasHistoryMembers" value=true}
			{break}
		{/if}
	{/foreach}

	{if $hasHistoryMembers}
		{foreach from=$mastheadRoles item="mastheadRole"}
			{if array_key_exists($mastheadRole->id, $mastheadUsers)}
				<section class="archive_doc_section">
					<h2>{$mastheadRole->getLocalizedData('name')|escape}</h2>
					<ul class="user_listing archive_person_grid" role="list">
						{foreach from=$mastheadUsers[$mastheadRole->id] item="mastheadUser"}
							<li class="archive_person_card">
								{strip}
									<span class="date_start">
										{foreach name="services" from=$mastheadUser['services'] item="service"}
											{translate key="common.fromUntil" from=$service['dateStart'] until=$service['dateEnd']}
											{if !$smarty.foreach.services.last}{translate key="common.commaListSeparator"}{/if}
										{/foreach}
									</span>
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
	{elseif trim(strip_tags((string) $currentContext->getLocalizedData('editorialHistory'))) === ''}
		<div class="archive_empty_panel">
			<p>No historical editorial terms have been archived publicly for this collection yet.</p>
			<div class="archive_empty_actions">
				<a class="preeminent_btn_secondary" href="{url page="about" op="editorialMasthead"}">Back to Editorial Masthead</a>
				<a class="preeminent_btn_secondary" href="{url page="catalog"}">Browse Catalog</a>
			</div>
		</div>
	{/if}

	{include file="frontend/components/editLink.tpl" page="management" op="settings" path="context" anchor="masthead" sectionTitleKey="common.editorialHistory"}
	{if trim(strip_tags((string) $currentContext->getLocalizedData('editorialHistory'))) !== ''}
		<div class="archive_prose">
			{$currentContext->getLocalizedData('editorialHistory')}
		</div>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
