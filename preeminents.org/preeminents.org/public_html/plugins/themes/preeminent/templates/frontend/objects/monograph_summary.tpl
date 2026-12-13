{**
 * plugins/themes/preeminent/templates/frontend/objects/monograph_summary.tpl
 *
 * Internet Archive-inspired item tile card for monograph listings, new releases,
 * search results, and root portal showcase.
 *}
<article class="obj_monograph_summary archive_item_tile{if $isFeatured} is_featured{/if}">
	{assign var=currentPublication value=$monograph->getCurrentPublication()}
	{capture assign=bookUrl}{if $press}{url press=$press->getPath() page="catalog" op="book" path=$monograph->getBestId()}{else}{url page="catalog" op="book" path=$monograph->getBestId()}{/if}{/capture}

	<a href="{$bookUrl}" class="cover archive_tile_media">
		{assign var="coverImage" value=$currentPublication->getLocalizedData('coverImage')}
		{assign var="coverUrl" value=$currentPublication->getLocalizedCoverImageUrl($monograph->getData('contextId'))}
		{assign var="thumbUrl" value=$currentPublication->getLocalizedCoverImageThumbnailUrl($monograph->getData('contextId'))}
		<img
			src="{$coverUrl|default:$thumbUrl}"
			alt="{$coverImage.altText|escape|default:$currentPublication->getLocalizedFullTitle(null, 'html')|strip_tags|escape}"
			decoding="async"
		>
		<span class="archive_media_badge">
			<svg viewBox="0 0 20 20" width="11" height="11" aria-hidden="true"><path fill="currentColor" d="M4 2.5A1.5 1.5 0 0 0 2.5 4v12A1.5 1.5 0 0 0 4 17.5h12.5V16H4.25a.75.75 0 0 1 0-1.5H17V2.5H4zm2 3h8v1.5H6V5.5zm0 3h6V10H6V8.5z"/></svg>
			TEXT
		</span>
		{if $press}
			<span class="archive_press_tag">{$press->getPath()|upper|escape}</span>
		{elseif $isFeatured}
			<span class="archive_press_tag is_featured_tag">FEATURED</span>
		{/if}
	</a>

	<div class="archive_tile_body">
		{if $currentPublication->getData('seriesPosition')}
			<div class="seriesPosition">
				{$currentPublication->getData('seriesPosition')|escape}
			</div>
		{/if}
		<{$heading} class="title">
			<a href="{$bookUrl}">
				{$currentPublication->getLocalizedFullTitle(null, 'html')|strip_unsafe_html}
			</a>
		</{$heading}>
		<div class="author">
			{$currentPublication->getAuthorString($authorUserGroups, true)|escape}
		</div>
		<div class="date">
			{$currentPublication->getData('datePublished')|date_format:$dateFormatLong}
		</div>
	</div>
</article>
