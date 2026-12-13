{**
 * plugins/themes/preeminent/templates/frontend/components/header.tpl
 *
 * Internet Archive-inspired dark top utility bar + collection identity ribbon.
 *}
{strip}
	{assign var="showingLogo" value=true}
	{if !$displayPageHeaderLogo}
		{assign var="showingLogo" value=false}
	{/if}
	{assign var="isRootPortalHome" value=false}
	{if !$currentContext && (!$requestedPage || $requestedPage === 'index')}
		{assign var="isRootPortalHome" value=true}
	{/if}
{/strip}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"}" xml:lang="{$currentLocale|replace:"_":"-"}">
{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
{include file="frontend/components/headerHead.tpl"}
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"}{if $showingLogo} has_site_logo{/if}{if $isRootPortalHome} is_archive_root_home{else} is_archive_subpage{/if}{if !$currentContext} is_archive_root{else} is_archive_collection{/if}" dir="{$currentLocaleLangDir|escape|default:"ltr"}">

	<div class="pkp_structure_page">

		<header class="pkp_structure_head archive_topbar" id="headerNavigationContainer" role="banner">
			{include file="frontend/components/skipLinks.tpl"}

			<div class="pkp_head_wrapper archive_topbar_inner">

				<div class="pkp_site_name_wrapper archive_brand_group">
					<button class="pkp_site_nav_toggle" type="button" aria-expanded="false" aria-controls="siteNavMenu">
						<span>{translate key="common.navigation.site"}</span>
					</button>

					{capture assign="siteHomeUrl"}{url press="index" page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}{/capture}
					{capture assign="homeUrl"}{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}{/capture}

					<div class="pkp_site_name archive_brand">
						<a href="{$siteHomeUrl}" class="archive_brand_link" title="Preeminent Digital Archive">
							<svg class="archive_pillars_svg" viewBox="0 0 32 32" width="24" height="24" aria-hidden="true" focusable="false">
								<polygon points="16,2 2,9 30,9" fill="currentColor"/>
								<rect x="4" y="10" width="24" height="2.2" fill="currentColor"/>
								<rect x="6" y="13.5" width="3" height="12" fill="currentColor"/>
								<rect x="11.5" y="13.5" width="3" height="12" fill="currentColor"/>
								<rect x="17.5" y="13.5" width="3" height="12" fill="currentColor"/>
								<rect x="23" y="13.5" width="3" height="12" fill="currentColor"/>
								<rect x="3" y="26.5" width="26" height="2.5" fill="currentColor"/>
								<rect x="1.5" y="29.5" width="29" height="1.8" fill="currentColor"/>
							</svg>
							<span class="archive_brand_wordmark">PREEMINENTS<span class="archive_brand_tld">.ORG</span></span>
						</a>
					</div>
				</div>

				{capture assign="primaryMenu"}
					{load_menu name="primary" id="navigationPrimary" ulClass="pkp_navigation_primary"}
				{/capture}

				<nav id="siteNavMenu" class="pkp_site_nav_menu archive_nav_shell" aria-label="{translate|escape key="common.navigation.site"}">
					<a id="siteNav"></a>
					<div class="pkp_navigation_primary_row">
						<div class="pkp_navigation_primary_wrapper">
							{if $primaryMenu|strip|trim}
								{$primaryMenu}
							{else}
								<ul id="navigationPrimary" class="pkp_navigation_primary pkp_nav_list archive_icon_nav">
									<li>
										<a href="{$siteHomeUrl}#archive-texts">
											<svg class="archive_nav_svg" viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M4 2.5A1.5 1.5 0 0 0 2.5 4v12A1.5 1.5 0 0 0 4 17.5h12.5V16H4.25a.75.75 0 0 1 0-1.5H17V2.5H4zm2 3h8v1.5H6V5.5zm0 3h6V10H6V8.5z"/></svg>
											<span>{translate key="plugins.themes.preeminent.nav.texts"}</span>
										</a>
									</li>
									<li>
										<a href="{$siteHomeUrl}#presses-directory" data-nav-filter="all">
											<svg class="archive_nav_svg" viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M3 3h6v6H3V3zm8 0h6v6h-6V3zM3 11h6v6H3v-6zm8 0h6v6h-6v-6z"/></svg>
											<span>{translate key="plugins.themes.preeminent.nav.collections"}</span>
										</a>
									</li>
									<li>
										<a href="{$siteHomeUrl}#presses-directory" data-nav-filter="academic">
											<svg class="archive_nav_svg" viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M10 2L1 6.5 10 11l7.5-3.75V13h1.5V6.5L10 2zM4 10.2V14c0 1.8 2.7 3.2 6 3.2s6-1.4 6-3.2v-3.8l-6 3-6-3z"/></svg>
											<span>{translate key="plugins.themes.preeminent.nav.academic"}</span>
										</a>
									</li>
									<li>
										<a href="{$siteHomeUrl}#presses-directory" data-nav-filter="periodicals">
											<svg class="archive_nav_svg" viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M2 4v11.5A1.5 1.5 0 0 0 3.5 17h13a1.5 1.5 0 0 0 1.5-1.5V6h-2v8.5H4V4H2zm4 2v8h8V6H6zm2 2h4v1.5H8V8zm0 3h4v1.5H8V11z"/></svg>
											<span>{translate key="plugins.themes.preeminent.nav.periodicals"}</span>
										</a>
									</li>
									<li>
										<a href="{$siteHomeUrl}#presses-directory" data-nav-filter="stem">
											<svg class="archive_nav_svg" viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M11.4 2l.4 1.8a6 6 0 0 1 1.6.9l1.7-.7 1.4 2.4-1.3 1.2c.1.5.1 1 .1 1.4s0 .9-.1 1.4l1.3 1.2-1.4 2.4-1.7-.7a6 6 0 0 1-1.6.9l-.4 1.8H8.6l-.4-1.8a6 6 0 0 1-1.6-.9l-1.7.7-1.4-2.4 1.3-1.2A6 6 0 0 1 4.7 9c0-.5 0-1 .1-1.4L3.5 6.4 4.9 4l1.7.7a6 6 0 0 1 1.6-.9L8.6 2h2.8zM10 6.5A2.5 2.5 0 1 0 10 11.5a2.5 2.5 0 0 0 0-5z"/></svg>
											<span>{translate key="plugins.themes.preeminent.nav.stem"}</span>
										</a>
									</li>
									<li>
										<a href="{$siteHomeUrl}#about-society">
											<svg class="archive_nav_svg" viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M10 2a8 8 0 1 0 0 16 8 8 0 0 0 0-16zm0 3.5a1 1 0 1 1 0 2 1 1 0 0 1 0-2zM8.75 9h2.25v5.5h-2.25V9z"/></svg>
											<span>{translate key="plugins.themes.preeminent.nav.about"}</span>
										</a>
									</li>
								</ul>
							{/if}

							{if !$isRootPortalHome && $requestedPage !== 'search'}
								{capture assign="headerSearchUrl"}{if $currentContext}{url page="search" op="search" escape=false}{else}{url press="index" page="search" op="search" escape=false}{/if}{/capture}
								<form class="archive_topbar_search" action="{$headerSearchUrl|strtok:"?"|escape}" method="get" role="search">
									<input type="search" name="query" value="{$searchQuery|default:''|escape}" placeholder="Search archive..." aria-label="{translate|escape key="common.searchQuery"}" />
									<button type="submit" aria-label="{translate|escape key="common.search"}">
										<svg viewBox="0 0 20 20" width="13" height="13" aria-hidden="true"><path fill="currentColor" d="M8.5 2a6.5 6.5 0 0 1 5.18 10.43l4.44 4.45-1.24 1.24-4.45-4.44A6.5 6.5 0 1 1 8.5 2zm0 1.8a4.7 4.7 0 1 0 0 9.4 4.7 4.7 0 0 0 0-9.4z"/></svg>
									</button>
								</form>
							{/if}
						</div>
					</div>

					<div class="archive_nav_utilities">
						<a class="archive_upload_cta" href="{if $currentContext}{url page="about" op="submissions"}{else}{url press="prp" page="about" op="submissions"}{/if}">
							<svg viewBox="0 0 20 20" width="13" height="13" aria-hidden="true"><path fill="currentColor" d="M9 13V6.4L6.7 8.7 5.3 7.3 10 2.6l4.7 4.7-1.4 1.4L11 6.4V13H9zm-5 2v2h12v-2h2v3a1 1 0 0 1-1 1H3a1 1 0 0 1-1-1v-3h2z"/></svg>
							<span>{translate key="plugins.themes.preeminent.nav.submit"}</span>
						</a>
						<div class="pkp_navigation_user_wrapper" id="navigationUserWrapper">
							{load_menu name="user" id="navigationUser" ulClass="pkp_navigation_user" liClass="profile"}
						</div>
					</div>
				</nav>
			</div>
		</header>

		{* Collection Context Sub-Bar shown on press subpages for instant orientation *}
		{if $currentContext && $requestedPage && $requestedPage !== 'index'}
			<div class="archive_context_ribbon" aria-label="Collection navigation">
				<div class="archive_context_ribbon_inner">
					<div class="archive_context_identity">
						<a href="{$siteHomeUrl}" class="archive_back_portal" title="Back to Preeminent Archive">
							<svg viewBox="0 0 20 20" width="12" height="12" aria-hidden="true"><path fill="currentColor" d="M12.7 15.3L7.4 10l5.3-5.3-1.4-1.4L4.6 10l6.7 6.7z"/></svg>
							Archive
						</a>
						<span class="archive_ribbon_sep" aria-hidden="true">/</span>
						<span class="archive_code_pill">{$currentContext->getPath()|upper|escape}</span>
						<a href="{url page="index"}" class="archive_context_title">{$currentContext->getLocalizedName()|escape}</a>
						{if isset($archiveContextItemCount)}
							<span class="archive_items_pill{if $archiveContextItemCount > 0} has_items{/if}">
								{if $archiveContextItemCount == 1}1 ITEM{else}{$archiveContextItemCount|intval} ITEMS{/if}
							</span>
						{/if}
					</div>
					<div class="archive_context_quicklinks">
						<a href="{url page="index"}" class="{if $requestedPage === 'index'}is-active{/if}">Overview</a>
						<a href="{url page="catalog"}" class="{if $requestedPage === 'catalog'}is-active{/if}">Catalog</a>
						<a href="{url page="about" op="submissions"}" class="{if $requestedPage === 'about' && $requestedOp === 'submissions'}is-active{/if}">Submissions</a>
						<a href="{url page="about"}" class="{if $requestedPage === 'about' && $requestedOp === 'index'}is-active{/if}">About</a>
						<a href="{url page="about" op="contact"}" class="{if $requestedPage === 'about' && $requestedOp === 'contact'}is-active{/if}">Contact</a>
					</div>
				</div>
			</div>
		{/if}

		{if $isFullWidth}
			{assign var=hasSidebar value=0}
		{/if}
		<div class="pkp_structure_content{if $hasSidebar} has_sidebar{/if}">
			<div class="pkp_structure_main" role="main">
				<a id="pkp_content_main"></a>
