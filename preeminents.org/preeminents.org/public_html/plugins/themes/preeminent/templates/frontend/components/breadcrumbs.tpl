{**
 * plugins/themes/preeminent/templates/frontend/components/breadcrumbs.tpl
 *
 * Archive.org-style breadcrumb trail for all press and site subpages.
 *}
<nav class="cmp_breadcrumbs archive_breadcrumbs" role="navigation" aria-label="Breadcrumb">
	<ol>
		{if $currentContext}
			<li>
				<a href="{url press="index" page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">Archive</a>
				<span class="separator" aria-hidden="true">/</span>
			</li>
		{/if}
		<li>
			<a href="{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">
				{if $currentContext}
					{$currentContext->getPath()|upper|escape} Home
				{else}
					{translate key="common.homepageNavigationLabel"}
				{/if}
			</a>
			<span class="separator" aria-hidden="true">/</span>
		</li>
		<li class="current">
			<span aria-current="page">
				{if $currentTitleKey}
					{translate key=$currentTitleKey}
				{else}
					{$currentTitle|escape}
				{/if}
			</span>
		</li>
	</ol>
</nav>
