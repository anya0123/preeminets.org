{**
 * plugins/themes/preeminent/templates/frontend/components/monographList.tpl
 *
 * Clean CSS Grid shelf without legacy float row wrappers or clearfix pseudo-element cells.
 *}
{if !$heading}
	{assign var="heading" value="h2"}
{/if}
{if !$titleKey}
	{assign var="monographHeading" value=$heading}
{elseif $heading == 'h2'}
	{assign var="monographHeading" value="h3"}
{elseif $heading == 'h3'}
	{assign var="monographHeading" value="h4"}
{else}
	{assign var="monographHeading" value="h5"}
{/if}

<div class="cmp_monographs_list archive_shelf_block">
	{if $titleKey}
		<div class="archive_section_header archive_shelf_header">
			<{$heading} class="title">
				<svg class="archive_section_svg" viewBox="0 0 20 20" width="16" height="16" aria-hidden="true"><path fill="currentColor" d="M4 2.5A1.5 1.5 0 0 0 2.5 4v12A1.5 1.5 0 0 0 4 17.5h12.5V16H4.25a.75.75 0 0 1 0-1.5H17V2.5H4zm2 3h8v1.5H6V5.5zm0 3h6V10H6V8.5z"/></svg>
				<span>{translate key=$titleKey}</span>
			</{$heading}>
		</div>
	{/if}

	<div class="archive_tile_grid">
		{foreach from=$monographs item=monograph}
			{if is_array($featured) && array_key_exists($monograph->getId(), $featured)}
				{assign var="isFeatured" value=true}
			{else}
				{assign var="isFeatured" value=false}
			{/if}
			{include file="frontend/objects/monograph_summary.tpl" monograph=$monograph isFeatured=$isFeatured heading=$monographHeading authorUserGroups=$authorUserGroups}
		{/foreach}
	</div>
</div>
