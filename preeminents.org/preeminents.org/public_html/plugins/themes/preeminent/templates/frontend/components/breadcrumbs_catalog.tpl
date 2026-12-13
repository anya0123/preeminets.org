{**
 * plugins/themes/preeminent/templates/frontend/components/breadcrumbs_catalog.tpl
 *
 * Archive.org-style breadcrumb trail for catalog, series, category, book, and chapter pages.
 *}
<nav class="cmp_breadcrumbs cmp_breadcrumbs_catalog archive_breadcrumbs" role="navigation" aria-label="Breadcrumb">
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
					{$currentContext->getPath()|upper|escape}
				{else}
					{translate key="common.homepageNavigationLabel"}
				{/if}
			</a>
			<span class="separator" aria-hidden="true">/</span>
		</li>
		{if $type !== 'catalog' && $currentTitleKey !== 'navigation.catalog'}
			<li>
				<a href="{url page="catalog" router=PKP\core\PKPApplication::ROUTE_PAGE}">
					{translate key="navigation.catalog"}
				</a>
				<span class="separator" aria-hidden="true">/</span>
			</li>
		{/if}
		{if $parent}
			<li>
				<a href="{url op=$type path=$parent->getPath()}">
					{$parent->getLocalizedTitle()|escape}
				</a>
				<span class="separator" aria-hidden="true">/</span>
			</li>
		{/if}
		{if $monographParentTitle && $monographParentUrl}
			<li>
				<a href="{$monographParentUrl}">
					{$monographParentTitle|escape}
				</a>
				<span class="separator" aria-hidden="true">/</span>
			</li>
		{/if}
		<li class="current" aria-current="page">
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
