{**
 * plugins/themes/preeminent/templates/frontend/pages/book.tpl
 *
 * Archive.org-style single monograph or chapter landing page with breadcrumbs.
 *}
{if $isChapterRequest}
	{assign var=pageTitle value=$chapter->getLocalizedFullTitle()}
{else}
	{assign var=pageTitle value=$publishedSubmission->getCurrentPublication()->getLocalizedFullTitle()}
{/if}

{include file="frontend/components/header.tpl" pageTitleTranslated=$pageTitle}

<div class="page page_book archive_book_page">
	{if $isChapterRequest}
		{assign var=bookTitleBreadcrumb value=$publishedSubmission->getCurrentPublication()->getLocalizedFullTitle(null, 'html')|strip_tags}
		{capture assign=bookParentUrl}{url page="catalog" op="book" path=$publishedSubmission->getBestId()}{/capture}
		{include file="frontend/components/breadcrumbs_catalog.tpl" type="book" monographParentTitle=$bookTitleBreadcrumb monographParentUrl=$bookParentUrl currentTitle=$chapter->getLocalizedFullTitle()}
		{include file="frontend/objects/chapter.tpl" monograph=$publishedSubmission}
	{else}
		{include file="frontend/components/breadcrumbs_catalog.tpl" type="book" currentTitle=$publishedSubmission->getCurrentPublication()->getLocalizedFullTitle(null, 'html')|strip_tags}
		{include file="frontend/objects/monograph_full.tpl" monograph=$publishedSubmission}
	{/if}

	{call_hook name="Templates::Catalog::Book::Footer::PageFooter"}
</div>

{include file="frontend/components/footer.tpl"}
