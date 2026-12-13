{**
 * plugins/themes/preeminent/templates/frontend/components/headerHead.tpl
 *
 * SEO-enriched frontend <head> with canonical URL, meta description, robots directive,
 * Open Graph, Twitter Cards, and Schema.org JSON-LD structured data.
 *}
<head>
	<meta charset="{$defaultCharset|escape}">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>{strip}
		{if $seoTitle}
			{$seoTitle|escape}
		{else}
			{$pageTitleTranslated|strip_tags}
			{if $requestedPage|escape|default:"index" != 'index' && $currentContext && $currentContext->getLocalizedName()}
				| {$currentContext->getLocalizedName()}
			{/if}
		{/if}
	{/strip}</title>

	{if $seoDescription && $seoEmitDescription|default:true}
		<meta name="description" content="{$seoDescription|escape}">
	{/if}
	{if $seoRobots}
		<meta name="robots" content="{$seoRobots|escape}">
	{/if}
	{if $seoCanonicalUrl}
		<link rel="canonical" href="{$seoCanonicalUrl|escape}">
	{/if}

	{if $seoTitle}
		<meta property="og:site_name" content="{$seoSiteName|escape}">
		<meta property="og:type" content="{$seoOgType|default:'website'|escape}">
		<meta property="og:title" content="{$seoTitle|escape}">
		{if $seoDescription}
			<meta property="og:description" content="{$seoDescription|escape}">
		{/if}
		{if $seoCanonicalUrl}
			<meta property="og:url" content="{$seoCanonicalUrl|escape}">
		{/if}
		{if $seoOgImage}
			<meta property="og:image" content="{$seoOgImage|escape}">
		{/if}

		<meta name="twitter:card" content="{if $seoOgImage}summary_large_image{else}summary{/if}">
		<meta name="twitter:title" content="{$seoTitle|escape}">
		{if $seoDescription}
			<meta name="twitter:description" content="{$seoDescription|escape}">
		{/if}
		{if $seoOgImage}
			<meta name="twitter:image" content="{$seoOgImage|escape}">
		{/if}
	{/if}

	{load_header context="frontend"}
	{load_stylesheet context="frontend"}
	{if $seoJsonLd}
		<script type="application/ld+json">{$seoJsonLd}</script>
	{/if}
</head>
