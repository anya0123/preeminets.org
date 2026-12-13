{**
 * plugins/themes/preeminent/templates/frontend/components/searchForm_simple.tpl
 *
 * Archive.org-styled search bar component used across Search and site headers.
 *}
{if !$currentJournal || $currentJournal->getData('publishingMode') != $smarty.const.PUBLISHING_MODE_NONE}
	{capture name="searchFormUrl"}{url page="search" op="search" escape=false}{/capture}
	{assign var=formUrlParameters value=[]}
	{$smarty.capture.searchFormUrl|parse_url:$smarty.const.PHP_URL_QUERY|strval|parse_str:$formUrlParameters}
	<form class="archive_collection_search_bar archive_search_form {$className|escape}" action="{$smarty.capture.searchFormUrl|strtok:"?"|escape}" method="get" role="search" aria-label="{translate|escape key="submission.search"}">
		{foreach from=$formUrlParameters key=paramKey item=paramValue}
			<input type="hidden" name="{$paramKey|escape}" value="{$paramValue|escape}"/>
		{/foreach}
		<span class="archive_inline_icon" aria-hidden="true">
			<svg viewBox="0 0 20 20" width="16" height="16"><path fill="currentColor" d="M8.5 2a6.5 6.5 0 0 1 5.18 10.43l4.44 4.45-1.24 1.24-4.45-4.44A6.5 6.5 0 1 1 8.5 2zm0 1.8a4.7 4.7 0 1 0 0 9.4 4.7 4.7 0 0 0 0-9.4z"/></svg>
		</span>
		{block name=searchQuerySimple}
			<input name="query" value="{$searchQuery|escape}" type="search" placeholder="Search monographs, authors, keywords, or series..." aria-label="{translate|escape key="common.searchQuery"}">
		{/block}

		<button type="submit">
			{translate key="common.search"}
		</button>
	</form>
{/if}
