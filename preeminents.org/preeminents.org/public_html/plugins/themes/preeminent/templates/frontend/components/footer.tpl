{**
 * plugins/themes/preeminent/templates/frontend/components/footer.tpl
 *
 * Internet Archive-inspired dark archival footer with cohesive multi-link band.
 *}

	</div><!-- pkp_structure_main -->

	{if empty($isFullWidth)}
		{capture assign="sidebarCode"}{call_hook name="Templates::Common::Sidebar"}{/capture}
		{if $sidebarCode}
			<div class="pkp_structure_sidebar left" role="complementary">
				{$sidebarCode}
			</div><!-- pkp_sidebar.left -->
		{/if}
	{/if}
</div><!-- pkp_structure_content -->

<div class="pkp_structure_footer_wrapper archive_footer_wrapper" role="contentinfo">
	<a id="pkp_content_footer"></a>

	<div class="pkp_structure_footer archive_footer">
		<div class="archive_footer_main">
			<div class="archive_footer_brandrow">
				<svg viewBox="0 0 32 32" width="18" height="18" aria-hidden="true" focusable="false">
					<polygon points="16,2 2,9 30,9" fill="currentColor"/>
					<rect x="4" y="10" width="24" height="2.2" fill="currentColor"/>
					<rect x="6" y="13.5" width="3" height="12" fill="currentColor"/>
					<rect x="11.5" y="13.5" width="3" height="12" fill="currentColor"/>
					<rect x="17.5" y="13.5" width="3" height="12" fill="currentColor"/>
					<rect x="23" y="13.5" width="3" height="12" fill="currentColor"/>
					<rect x="3" y="26.5" width="26" height="2.5" fill="currentColor"/>
					<rect x="1.5" y="29.5" width="29" height="1.8" fill="currentColor"/>
				</svg>
				<span>PREEMINENTS.ORG &mdash; Open-Access Digital Archive</span>
			</div>
			<div class="archive_footer_links">
				<a href="{url press="index" page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}">Archive Home</a>
				<span aria-hidden="true">·</span>
				<a href="{url press="prp" page="index"}">Preeminent Research Publication</a>
				<span aria-hidden="true">·</span>
				<a href="{url press="pijc" page="catalog"}">PIJC Catalog</a>
				<span aria-hidden="true">·</span>
				<a href="{if $currentContext}{url page="search"}{else}{url press="index" page="search"}{/if}">Search Archive</a>
				<span aria-hidden="true">·</span>
				<a href="{if $currentContext}{url page="about" op="privacy"}{else}{url press="prp" page="about" op="privacy"}{/if}">Privacy Policy</a>
				<span aria-hidden="true">·</span>
				<a href="{if $currentContext}{url page="about" op="contact"}{else}{url press="prp" page="about" op="contact"}{/if}">Contact Editorial Office</a>
			</div>
			{if $pageFooter}
				<div class="pkp_footer_content">
					{$pageFooter}
				</div>
			{/if}
		</div>

		<div class="pkp_brand_footer">
			<a href="{url page="about" op="aboutThisPublishingSystem"}" title="{translate|escape key="about.aboutThisPublishingSystem"}">
				<img alt="{translate key="about.aboutThisPublishingSystem"}" src="{$baseUrl}/{$brandImage}">
			</a>
		</div>
	</div>
</div><!-- pkp_structure_footer_wrapper -->

</div><!-- pkp_structure_page -->

{load_script context="frontend"}

{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
