{**
 * plugins/themes/preeminent/templates/frontend/objects/chapter.tpl
 *
 * Internet Archive-inspired chapter view matching the Monograph Theater layout.
 *}
<div class="obj_monograph_full obj_chapter archive_book_record">

	{if $currentPublication->getId() !== $publication->getId()}
		<div class="cmp_notification notice">
			{if $currentPublication->getID()|in_array:$chapterPublicationIds}
				{capture assign="latestVersionUrl"}{url page="catalog" op="book" path=$monograph->getBestId()|to_array:"chapter":$chapter->getSourceChapterId()}{/capture}
			{else}
				{capture assign="latestVersionUrl"}{url page="catalog" op="book" path=$monograph->getBestId()}{/capture}
			{/if}
			{translate key="submission.outdatedVersion"
				datePublished=$publication->getData('datePublished')|date_format:$dateFormatShort
				urlRecentVersion=$latestVersionUrl|escape
			}
		</div>
	{/if}

	{assign var="coverImage" value=$publication->getLocalizedData('coverImage')}
	{assign var="coverFull" value=$publication->getLocalizedCoverImageUrl($monograph->getData('contextId'))}
	{assign var="coverThumb" value=$publication->getLocalizedCoverImageThumbnailUrl($monograph->getData('contextId'))}
	{pluck_files assign=chapterFiles files=$availableFiles by="chapter" value=$chapter->getId()}

	<section class="archive_item_theater">
		<div class="archive_theater_visual">
			<div class="archive_theater_cover_frame">
				<a href="{if $publication->getId() === $currentPublication->getId()}{url page="catalog" op="book" path=$monograph->getId()}{else}{url page="catalog" op="book" path=$monograph->getBestId()|to_array:"version":$publication->getId()}{/if}">
					<img
						src="{$archiveCoverFullUrl|default:$coverFull|default:$coverThumb}"
						alt="{$coverImage.altText|escape|default:$chapter->getLocalizedFullTitle()|escape}"
						decoding="async"
					>
				</a>
			</div>
		</div>

		<div class="archive_theater_info">
			<div class="archive_theater_badges">
				<span class="archive_theater_media_badge">CHAPTER RECORD</span>
				{if $currentContext}
					<a href="{url page="index"}" class="archive_theater_collection_pill">{$currentContext->getPath()|upper|escape} Collection</a>
				{/if}
			</div>

			<h1 class="title">
				{$chapter->getLocalizedFullTitle()|escape}
			</h1>

			{include file="frontend/components/authors.tpl" authors=$chapterAuthors}

			<div class="archive_theater_actions">
				{if $archiveCitationText}
					<button type="button" class="archive_theater_btn" id="archiveCopyCitationBtn" data-citation="{$archiveCitationText|escape}">
						<svg viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M6 2h9a2 2 0 0 1 2 2v11h-2V4H6V2zm-3 4h9a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2zm0 2v9h9V8H3z"/></svg>
						<span>Cite / Copy Citation</span>
					</button>
				{/if}
				<a href="{if $publication->getId() === $currentPublication->getId()}{url page="catalog" op="book" path=$monograph->getId()}{else}{url page="catalog" op="book" path=$monograph->getBestId()|to_array:"version":$publication->getId()}{/if}" class="archive_theater_btn archive_theater_btn_ghost">
					← Full Volume
				</a>
			</div>

			{if $chapterFiles|@count}
				<div class="archive_theater_downloads">
					{include file="frontend/components/publicationFormats.tpl" publicationFiles=$chapterFiles}
				</div>
			{/if}
		</div>
	</section>

	<div class="archive_record_grid">
		<div class="main_entry archive_record_main">

			{assign var=doiObject value=$chapter->getData('doiObject')}
			{if $doiObject}
				{assign var="doiUrl" value=$doiObject->getData('resolvingUrl')|escape}
				<section class="archive_record_section item doi">
					<h2 class="archive_record_heading">{translate key="doi.readerDisplayName"}</h2>
					<div class="value"><a href="{$doiUrl}" class="archive_doi_link">{$doiUrl}</a></div>
				</section>
			{/if}

			{assign var="chapterAbstract" value=$chapter->getLocalizedData('abstract')}
			{if trim(strip_tags((string) $chapterAbstract)) !== ''}
				<section class="archive_record_section item abstract">
					<h2 class="archive_record_heading">{translate key="submission.synopsis"}</h2>
					<div class="value archive_prose">{$chapterAbstract|strip_unsafe_html}</div>
				</section>
			{/if}

			{call_hook name="Templates::Catalog::Chapter::Main"}

			{assign var="hasBiographies" value=0}
			{foreach from=$chapterAuthors item=author}
				{if trim(strip_tags((string) $author->getLocalizedBiography())) !== ''}
					{assign var="hasBiographies" value=$hasBiographies+1}
				{/if}
			{/foreach}
			{if $hasBiographies}
				<section class="archive_record_section item author_bios">
					<h2 class="archive_record_heading">
						{if $hasBiographies > 1}{translate key="submission.authorBiographies"}{else}{translate key="submission.authorBiography"}{/if}
					</h2>
					{foreach from=$chapterAuthors item=author}
						{if trim(strip_tags((string) $author->getLocalizedBiography())) !== ''}
							<div class="sub_item archive_bio_card">
								<div class="label">
									{if $author->getLocalizedAffiliationNamesAsString()}
										{capture assign="authorName"}{$author->getFullName()|escape}{/capture}
										{capture assign="authorAffiliations"}<span class="affiliation">{$author->getLocalizedAffiliationNamesAsString(null, ', ')|escape}</span>{/capture}
										{translate key="submission.authorWithAffiliation" name=$authorName affiliation=$authorAffiliations}
									{else}
										{$author->getFullName()|escape}
									{/if}
								</div>
								<div class="value archive_prose">{$author->getLocalizedBiography()|strip_unsafe_html}</div>
							</div>
						{/if}
					{/foreach}
				</section>
			{/if}
		</div>

		<aside class="entry_details archive_record_meta_card" aria-label="Chapter metadata">
			<div class="archive_meta_card_header">Chapter Metadata</div>

			<div class="archive_meta_row">
				<div class="archive_meta_label">{translate key="chapter.volume"}</div>
				<div class="archive_meta_value">
					<a href="{if $publication->getId() === $currentPublication->getId()}{url page="catalog" op="book" path=$monograph->getId()}{else}{url page="catalog" op="book" path=$monograph->getBestId()|to_array:"version":$publication->getId()}{/if}">
						{$publication->getLocalizedFullTitle(null, 'html')|strip_unsafe_html}
					</a>
				</div>
			</div>

			{if $chapter->getPages()}
				<div class="archive_meta_row">
					<div class="archive_meta_label">{translate key="chapter.pages"}</div>
					<div class="archive_meta_value">{$chapter->getPages()|escape}</div>
				</div>
			{/if}

			{if $publication->getData('datePublished')}
				<div class="archive_meta_row">
					<div class="archive_meta_label">
						{if $publication->getData('datePublished')|date_format:$dateFormatShort > $smarty.now|date_format:$dateFormatShort}{translate key="catalog.forthcoming"}{else}{translate key="catalog.published"}{/if}
					</div>
					<div class="archive_meta_value">
						{if $sourceChapter->getId() === $chapter->getId()}
							<span>{$firstDatePublished|date_format:$dateFormatLong}</span>
						{else}
							<span>{translate key="submission.updatedOn" datePublished=$firstDatePublished|date_format:$dateFormatLong dateUpdated=$datePublished|date_format:$dateFormatLong}</span>
						{/if}
					</div>
				</div>
			{/if}

			{if $series}
				<div class="archive_meta_row">
					<div class="archive_meta_label">{translate key="series.series"}</div>
					<div class="archive_meta_value">
						<a href="{url page="catalog" op="series" path=$series->getPath()}">{$series->getLocalizedFullTitle()|escape}</a>
					</div>
				</div>
			{/if}

			{if $categories}
				<div class="archive_meta_row">
					<div class="archive_meta_label">{translate key="catalog.categories"}</div>
					<ul class="archive_meta_list">
						{foreach from=$categories item="category"}
							<li><a href="{url op="category" path=$category->getPath()}">{$category->getLocalizedTitle()|strip_unsafe_html}</a></li>
						{/foreach}
					</ul>
				</div>
			{/if}

			{if $publication->getData('copyrightYear') && $publication->getLocalizedData('copyrightHolder')}
				<div class="archive_meta_row">
					<div class="archive_meta_label">Rights</div>
					<div class="archive_meta_value">{translate|escape key="submission.copyrightStatement" copyrightYear=$publication->getData('copyrightYear') copyrightHolder=$publication->getLocalizedData('copyrightHolder')}</div>
				</div>
			{/if}

			{if $chapter->getData('licenseUrl') || $publication->getData('licenseUrl')}
				<div class="archive_meta_row">
					<div class="archive_meta_label">{translate key="submission.license"}</div>
					<div class="archive_meta_value">
						{if $ccLicenseBadge}
							{$ccLicenseBadge}
						{elseif $chapter->getData('licenseUrl')}
							<a href="{$chapter->getData('licenseUrl')|escape}">{translate key="submission.license"}</a>
						{else}
							<a href="{$publication->getData('licenseUrl')|escape}">{translate key="submission.license"}</a>
						{/if}
					</div>
				</div>
			{/if}

			{call_hook name="Templates::Catalog::Chapter::Details"}
		</aside>
	</div>
</div>
