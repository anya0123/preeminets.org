{**
 * plugins/themes/preeminent/templates/frontend/pages/contact.tpl
 *
 * Archive.org-styled Editorial & Support Contact page.
 *}
{include file="frontend/components/header.tpl" pageTitle="about.contact"}

<div class="page page_contact archive_doc_page">
	{include file="frontend/components/breadcrumbs.tpl" currentTitleKey="about.contact"}

	<div class="archive_doc_header">
		<h1>
			{translate key="about.contact"}
			{include file="frontend/components/editLink.tpl" page="management" op="settings" path="context" anchor="contact" sectionTitleKey="about.contact"}
		</h1>
		{if $currentContext}
			<p class="archive_doc_subtitle">{$currentContext->getLocalizedName()|escape} &mdash; Preeminent Welfare Society (R) India</p>
		{/if}
	</div>

	<div class="contact_section archive_contact_grid">
		{if $contactTitle || $contactName || $contactAffiliation || $contactPhone || $contactEmail}
			<div class="contact primary archive_info_card">
				<div class="archive_info_card_label">
					<svg viewBox="0 0 20 20" width="15" height="15" aria-hidden="true"><path fill="currentColor" d="M2.5 4.5A1.5 1.5 0 0 1 4 3h12a1.5 1.5 0 0 1 1.5 1.5v11A1.5 1.5 0 0 1 16 17H4a1.5 1.5 0 0 1-1.5-1.5v-11zm1.8 1.2L10 9.8l5.7-4.1H4.3zm-.3 1.9V15h12V7.6l-5.5 3.9a.9.9 0 0 1-1 0L4 7.6z"/></svg>
					{translate key="about.contact.principalContact"}
				</div>
				{if $contactName}
					<div class="name">{$contactName|escape}</div>
				{/if}
				{if $contactTitle}
					<div class="title">{$contactTitle|escape}</div>
				{/if}
				{if $contactAffiliation}
					<div class="affiliation">{$contactAffiliation|strip_unsafe_html}</div>
				{/if}
				{if $contactPhone}
					<div class="phone">
						<span class="label">{translate key="about.contact.phone"}</span>
						<span class="value">{$contactPhone|escape}</span>
					</div>
				{/if}
				{if $contactEmail}
					<div class="email">
						{mailto address=$contactEmail encode='javascript'}
					</div>
				{/if}
			</div>
		{/if}

		{if $supportName || $supportPhone || $supportEmail || $mailingAddress}
			<div class="contact support archive_info_card">
				<div class="archive_info_card_label">
					<svg viewBox="0 0 20 20" width="15" height="15" aria-hidden="true"><path fill="currentColor" d="M10 2a8 8 0 1 0 0 16 8 8 0 0 0 0-16zm0 3.5a1 1 0 1 1 0 2 1 1 0 0 1 0-2zM8.75 9h2.25v5.5h-2.25V9z"/></svg>
					{if $supportName || $supportPhone || $supportEmail}{translate key="about.contact.supportContact"}{else}Editorial Office Address{/if}
				</div>
				{if $supportName}
					<div class="name">{$supportName|escape}</div>
				{/if}
				{if $supportPhone}
					<div class="phone">
						<span class="label">{translate key="about.contact.phone"}</span>
						<span class="value">{$supportPhone|escape}</span>
					</div>
				{/if}
				{if $supportEmail}
					<div class="email">
						{mailto address=$supportEmail encode='javascript'}
					</div>
				{/if}
				{if $mailingAddress}
					<div class="address">
						{$mailingAddress|nl2br|strip_unsafe_html}
					</div>
				{/if}
			</div>
		{else}
			<div class="contact support archive_info_card">
				<div class="archive_info_card_label">
					<svg viewBox="0 0 20 20" width="15" height="15" aria-hidden="true"><path fill="currentColor" d="M10 2L2 6v1.5h16V6L10 2zm-6 7v6h2.5V9H4zm4.75 0v6h2.5V9h-2.5zM13.5 9v6H16V9h-2.5zM2 16.5V18h16v-1.5H2z"/></svg>
					Publishing Organization
				</div>
				<div class="name">Preeminent Welfare Society (R) India</div>
				<div class="affiliation">Open-Access Scholarly Publishing &amp; Digital Research Archive</div>
				<div class="email">
					<a href="{url page="about" op="submissions"}">View Submission Guidelines →</a>
				</div>
			</div>
		{/if}
	</div>

	{if $currentContext}
		<div class="archive_doc_footer_bar">
			<a class="preeminent_btn_primary" href="{url page="catalog"}">Browse Collection</a>
			<a class="preeminent_btn_secondary" href="{url page="about"}">About This Press</a>
			<a class="preeminent_btn_secondary" href="{url page="about" op="submissions"}">Submit a Work</a>
		</div>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
