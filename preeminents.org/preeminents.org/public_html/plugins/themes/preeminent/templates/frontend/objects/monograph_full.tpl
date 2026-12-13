{**
 * plugins/themes/preeminent/templates/frontend/objects/monograph_full.tpl
 *
 * Internet Archive-inspired item theater + structured scholarly metadata record.
 *}
<div class="obj_monograph_full archive_book_record">

	{if $publication->getData('status') !== \PKP\submission\PKPSubmission::STATUS_PUBLISHED}
		<div class="cmp_notification notice">
			{capture assign="submissionUrl"}{url page="dashboard" op="editorial" workflowSubmissionId=$monograph->getId()}{/capture}
			{translate key="submission.viewingPreview" url=$submissionUrl}
		</div>
	{/if}

	{if $currentPublication->getId() !== $publication->getId()}
		<div class="cmp_notification notice">
			{capture assign="latestVersionUrl"}{url page="catalog" op="book" path=$monograph->getBestId()}{/capture}
			{translate key="submission.outdatedVersion"
				datePublished=$publication->getData('datePublished')|date_format:$dateFormatShort
				urlRecentVersion=$latestVersionUrl|escape
			}
		</div>
	{/if}

	{* Archive.org Dark Item Theater Stage *}
	{assign var="coverImage" value=$publication->getLocalizedData('coverImage')}
	{assign var="coverFull" value=$publication->getLocalizedCoverImageUrl($monograph->getData('contextId'))}
	{assign var="coverThumb" value=$publication->getLocalizedCoverImageThumbnailUrl($monograph->getData('contextId'))}
	{pluck_files assign=bookFiles files=$availableFiles by="chapter" value=0}

	<section class="archive_item_theater">
		<div class="archive_theater_visual">
			<div class="archive_theater_cover_frame">
				<img
					src="{$archiveCoverFullUrl|default:$coverFull|default:$coverThumb}"
					alt="{$coverImage.altText|escape|default:$publication->getLocalizedFullTitle(null, 'html')|strip_tags|escape}"
					decoding="async"
				>
			</div>
		</div>

		<div class="archive_theater_info">
			<div class="archive_theater_badges">
				<span class="archive_theater_media_badge">
					<svg viewBox="0 0 20 20" width="12" height="12" aria-hidden="true"><path fill="currentColor" d="M4 2.5A1.5 1.5 0 0 0 2.5 4v12A1.5 1.5 0 0 0 4 17.5h12.5V16H4.25a.75.75 0 0 1 0-1.5H17V2.5H4zm2 3h8v1.5H6V5.5zm0 3h6V10H6V8.5z"/></svg>
					OPEN ACCESS MONOGRAPH
				</span>
				{if $currentContext}
					<a href="{url page="index"}" class="archive_theater_collection_pill">{$currentContext->getPath()|upper|escape} Collection</a>
				{/if}
				{if $publication->getData('datePublished')}
					<span class="archive_theater_year_pill">{$publication->getData('datePublished')|date_format:"Y"}</span>
				{/if}
			</div>

			<h1 class="title">
				{$publication->getLocalizedFullTitle(null, 'html')|strip_unsafe_html}
			</h1>

			{include file="frontend/components/authors.tpl" authors=$publication->getData('authors')}

			<div class="archive_theater_actions">
				{if $archiveCitationText}
					<button type="button" class="archive_theater_btn" id="archiveCopyCitationBtn" data-citation="{$archiveCitationText|escape}">
						<svg viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M6 2h9a2 2 0 0 1 2 2v11h-2V4H6V2zm-3 4h9a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2zm0 2v9h9V8H3z"/></svg>
						<span>Cite / Copy Citation</span>
					</button>
				{/if}
				<a href="{url page="catalog"}" class="archive_theater_btn archive_theater_btn_ghost">
					<svg viewBox="0 0 20 20" width="14" height="14" aria-hidden="true"><path fill="currentColor" d="M3 3h6v6H3V3zm8 0h6v6h-6V3zM3 11h6v6H3v-6zm8 0h6v6h-6v-6z"/></svg>
					Browse {$currentContext->getPath()|upper|escape} Catalog
				</a>
			</div>

			{if $bookFiles|@count || $remotePublicationFormats|@count}
				<div class="archive_theater_downloads">
					{include file="frontend/components/publicationFormats.tpl" publicationFiles=$bookFiles}
				</div>
			{else}
				<p class="archive_theater_note">
					Archival bibliographic record verified and indexed. Digital edition downloads will appear here when full-text publication files are uploaded by the editorial office.
				</p>
			{/if}
		</div>
	</section>

	{* Two-Column Scholarly Record & Metadata Table *}
	<div class="archive_record_grid">
		<div class="main_entry archive_record_main">

			{assign var=monographDoiObject value=$monograph->getCurrentPublication()->getData('doiObject')}
			{if $monographDoiObject}
				{assign var="doiUrl" value=$monographDoiObject->getData('resolvingUrl')|escape}
				<section class="archive_record_section item doi">
					<h2 class="archive_record_heading">{translate key="doi.readerDisplayName"}</h2>
					<div class="value">
						<a href="{$doiUrl}" class="archive_doi_link">{$doiUrl}</a>
					</div>
				</section>
			{/if}

			{assign var="abstractRaw" value=$publication->getLocalizedData('abstract')}
			{if trim(strip_tags((string) $abstractRaw)) !== ''}
				<section class="archive_record_section item abstract">
					<h2 class="archive_record_heading">{translate key="submission.synopsis"}</h2>
					<div class="value archive_prose">
						{$abstractRaw|strip_unsafe_html}
					</div>
				</section>
			{/if}

			{if !empty($publication->getLocalizedData('keywords'))}
				<section class="archive_record_section item keywords">
					<h2 class="archive_record_heading">{translate key="common.keywords"}</h2>
					<div class="archive_keyword_pills">
						{foreach from=$publication->getLocalizedData('keywords') item=keyword}
							{foreach from=","|explode:$keyword item=singleKeyword}
								{assign var="trimmedKeyword" value=$singleKeyword|trim}
								{if $trimmedKeyword !== ''}
									<a class="archive_keyword_pill" href="{url page="search" op="search" query=$trimmedKeyword}">{$trimmedKeyword|escape}</a>
								{/if}
							{/foreach}
						{/foreach}
					</div>
				</section>
			{/if}

			{if $chapters|@count}
				<section class="archive_record_section item chapters">
					<h2 class="archive_record_heading">{translate key="submission.chapters"}</h2>
					<ul class="archive_chapters_list">
						{foreach from=$chapters item=chapter}
							{assign var=chapterId value=$chapter->getId()}
							<li class="archive_chapter_row">
								{if $chapter->isPageEnabled()}
									{if $publication->getId() === $currentPublication->getId()}
										<a class="archive_chapter_link" href="{url page="catalog" op="book" path=$monograph->getBestId()|to_array:"chapter":$chapter->getSourceChapterId()}">
									{else}
										<a class="archive_chapter_link" href="{url page="catalog" op="book" path=$monograph->getBestId()|to_array:"version":$publication->getId():"chapter":$chapter->getSourceChapterId()}">
									{/if}
								{/if}
								<div class="title">
									{$chapter->getLocalizedTitle()|escape}
									{if $chapter->getLocalizedSubtitle() != ''}
										<div class="subtitle">{$chapter->getLocalizedSubtitle()|escape}</div>
									{/if}
								</div>
								{if $chapter->isPageEnabled()}
									</a>
								{/if}
								{assign var=chapterAuthors value=$chapter->getAuthorNamesAsString()}
								{if $authorString != $chapterAuthors && $chapterAuthors}
									<div class="authors">{$chapterAuthors|escape}</div>
								{/if}

								{assign var=chapterDoiObject value=$chapter->getData('doiObject')}
								{if $chapterDoiObject}
									{assign var="doiUrl" value=$chapterDoiObject->getData('resolvingUrl')|escape}
									<div class="doi">{translate key="doi.readerDisplayName"} <a href="{$doiUrl}">{$doiUrl}</a></div>
								{/if}

								{pluck_files assign="chapterFiles" files=$availableFiles by="chapter" value=$chapterId}
								{if $chapterFiles|@count}
									<div class="files">
										{foreach from=$publicationFormats item=format}
											{pluck_files assign="pubFormatFiles" files=$chapterFiles by="publicationFormat" value=$format->getId()}
											{foreach from=$pubFormatFiles item=file}
												{assign var=useFileName value=false}
												{if $pubFormatFiles|@count > 1}
													{assign var=useFileName value=true}
												{/if}
												{include file="frontend/components/downloadLink.tpl" downloadFile=$file monograph=$monograph publicationFormat=$format currency=$currency useFilename=$useFileName}
											{/foreach}
										{/foreach}
									</div>
								{/if}
							</li>
						{/foreach}
					</ul>
				</section>
			{/if}

			{call_hook name="Templates::Catalog::Book::Main"}

			{if $activeTheme && $activeTheme->getOption('displayStats') != 'none'}
				{$activeTheme->displayUsageStatsGraph($monograph->getId())}
				<section class="archive_record_section item downloads_chart">
					<h2 class="archive_record_heading">{translate key="plugins.themes.default.displayStats.downloads"}</h2>
					<div class="value">
						<canvas class="usageStatsGraph" data-object-type="Submission" data-object-id="{$monograph->getId()|escape}"></canvas>
						<div class="usageStatsUnavailable" data-object-type="Submission" data-object-id="{$monograph->getId()|escape}">
							{translate key="plugins.themes.default.displayStats.noStats"}
						</div>
					</div>
				</section>
			{/if}

			{assign var="hasBiographies" value=0}
			{foreach from=$publication->getData('authors') item=author}
				{if trim(strip_tags((string) $author->getLocalizedBiography())) !== ''}
					{assign var="hasBiographies" value=$hasBiographies+1}
				{/if}
			{/foreach}
			{if $hasBiographies}
				<section class="archive_record_section item author_bios">
					<h2 class="archive_record_heading">
						{if $hasBiographies > 1}
							{translate key="submission.authorBiographies"}
						{else}
							{translate key="submission.authorBiography"}
						{/if}
					</h2>
					{foreach from=$publication->getData('authors') item=author}
						{if trim(strip_tags((string) $author->getLocalizedBiography())) !== ''}
							<div class="sub_item archive_bio_card">
								<div class="label">
									{if $author->getLocalizedAffiliationNamesAsString()}
										{capture assign="authorName"}{$author->getFullName()|escape}{/capture}
										{capture assign="authorAffiliations"} {$author->getLocalizedAffiliationNamesAsString(null, ', ')|escape} {/capture}
										{translate key="submission.authorWithAffiliation" name=$authorName affiliation=$authorAffiliations}
									{else}
										{$author->getFullName()|escape}
									{/if}
								</div>
								<div class="value archive_prose">
									{$author->getLocalizedBiography()|strip_unsafe_html}
								</div>
							</div>
						{/if}
					{/foreach}
				</section>
			{/if}

			{assign var="citationsRawClean" value=$publication->getData('citationsRaw')|strip_tags|trim}
			{if ($citations && count($citations)) || $citationsRawClean !== ''}
				<section class="archive_record_section item references">
					<h2 class="archive_record_heading">{translate key="submission.citations"}</h2>
					<div class="value archive_prose">
						{if $citations && count($citations)}
							{foreach from=$citations item=$citation}
								<p>{$citation->getCitationWithLinks()|strip_unsafe_html}</p>
							{/foreach}
						{else}
							{$publication->getData('citationsRaw')|escape|nl2br}
						{/if}
					</div>
				</section>
			{/if}

		</div>

		<aside class="entry_details archive_record_meta_card" aria-label="Item metadata">
			<div class="archive_meta_card_header">Archival Metadata</div>

			{if $currentContext}
				<div class="archive_meta_row">
					<div class="archive_meta_label">Collection</div>
					<div class="archive_meta_value">
						<a href="{url page="index"}">{$currentContext->getLocalizedName()|escape}</a>
					</div>
				</div>
			{/if}

			{if $publication->getData('datePublished')}
				<div class="archive_meta_row">
					<div class="archive_meta_label">
						{if $publication->getData('datePublished')|date_format:"Y-m-d" > $smarty.now|date_format:"Y-m-d"}
							{translate key="catalog.forthcoming"}
						{else}
							{translate key="catalog.published"}
						{/if}
					</div>
					<div class="archive_meta_value">
						{if $firstPublication->getId() === $publication->getId()}
							<span>{$firstPublication->getData('datePublished')|date_format:$dateFormatLong}</span>
						{else}
							<span>{translate key="submission.updatedOn" datePublished=$firstPublication->getData('datePublished')|date_format:$dateFormatLong dateUpdated=$publication->getData('datePublished')|date_format:$dateFormatLong}</span>
						{/if}
					</div>
				</div>
			{/if}

			{if count($monograph->getPublishedPublications()) > 1}
				<div class="archive_meta_row versions">
					<div class="archive_meta_label">{translate key="submission.versions"}</div>
					<ul class="archive_meta_list">
						{foreach from=array_reverse($monograph->getPublishedPublications()) item=iPublication}
							{capture assign="name"}{translate key="submission.versionIdentity" datePublished=$iPublication->getData('datePublished')|date_format:$dateFormatShort version=$iPublication->getData('version')}{/capture}
							<li>
								{if $iPublication->getId() === $publication->getId()}
									{$name}
								{elseif $iPublication->getId() === $currentPublication->getId()}
									<a href="{url page="catalog" op="book" path=$monograph->getBestId()}">{$name}</a>
								{else}
									<a href="{url page="catalog" op="book" path=$monograph->getBestId()|to_array:"version":$iPublication->getId()}">{$name}</a>
								{/if}
							</li>
						{/foreach}
					</ul>
				</div>
			{/if}

			{if $series}
				<div class="archive_meta_row">
					<div class="archive_meta_label">{translate key="series.series"}</div>
					<div class="archive_meta_value">
						<a href="{url page="catalog" op="series" path=$series->getPath()}">
							{$series->getLocalizedFullTitle()|escape}
						</a>
						{if $series->getOnlineISSN()}
							<div class="archive_meta_sub">eISSN: {$series->getOnlineISSN()|escape}</div>
						{/if}
						{if $series->getPrintISSN()}
							<div class="archive_meta_sub">ISSN: {$series->getPrintISSN()|escape}</div>
						{/if}
					</div>
				</div>
			{/if}

			{if $categories}
				<div class="archive_meta_row">
					<div class="archive_meta_label">{translate key="catalog.categories"}</div>
					<ul class="archive_meta_list">
						{foreach from=$categories item="category"}
							<li>
								<a href="{url op="category" path=$category->getPath()}">
									{$category->getLocalizedTitle()|strip_unsafe_html}
								</a>
							</li>
						{/foreach}
					</ul>
				</div>
			{/if}

			{if $publication->getLocalizedData('dataAvailability')}
				<div class="archive_meta_row">
					<div class="archive_meta_label">{translate key="submission.dataAvailability"}</div>
					<div class="archive_meta_value">{$publication->getLocalizedData('dataAvailability')|strip_unsafe_html}</div>
				</div>
			{/if}

			{if count($publicationFormats)}
				{foreach from=$publicationFormats item="publicationFormat"}
					{if $publicationFormat->getIsApproved()}
						{assign var=identificationCodes value=$publicationFormat->getIdentificationCodes()}
						{assign var=identificationCodes value=$identificationCodes->toArray()}
						{assign var=publicationDates value=$publicationFormat->getPublicationDates()}
						{assign var=publicationDates value=$publicationDates->toArray()}
						{assign var=hasPubId value=false}
						{foreach from=$pubIdPlugins item=pubIdPlugin}
							{assign var=pubIdType value=$pubIdPlugin->getPubIdType()}
							{if $publicationFormat->getStoredPubId($pubIdType)}
								{assign var=hasPubId value=true}
								{break}
							{/if}
						{/foreach}
						{if $publicationFormat->getDoi()}
							{assign var=hasPubId value=true}
						{/if}
						{if !$identificationCodes && !$publicationDates && !$hasPubId && !$publicationFormat->getPhysicalFormat()}
							{continue}
						{/if}
						<div class="archive_meta_row publication_format">
							<div class="archive_meta_label">
								{if count($publicationFormats) > 1}{$publicationFormat->getLocalizedName()|escape}{else}{translate key="monograph.miscellaneousDetails"}{/if}
							</div>
							<div class="archive_meta_value">
								{if $identificationCodes}
									{foreach from=$identificationCodes item=identificationCode}
										<div class="archive_meta_sub"><strong>{$identificationCode->getNameForONIXCode()|escape}:</strong> {$identificationCode->getValue()|escape}</div>
									{/foreach}
								{/if}
								{if $publicationDates}
									{foreach from=$publicationDates item=publicationDate}
										{assign var=dates value=$publicationDate->getReadableDates()}
										<div class="archive_meta_sub"><strong>{$publicationDate->getNameForONIXCode()|escape}:</strong> {if $publicationDate->isFreeText() || $dates|@count == 1}{$dates[0]|escape}{else}{$dates[0]|escape}&mdash;{$dates[1]|escape}{/if}</div>
									{/foreach}
								{/if}
								{foreach from=$pubIdPlugins item=pubIdPlugin}
									{assign var=pubIdType value=$pubIdPlugin->getPubIdType()}
									{assign var=storedPubId value=$publicationFormat->getStoredPubId($pubIdType)}
									{if $storedPubId != ''}
										<div class="archive_meta_sub"><strong>{$pubIdType}:</strong> {$storedPubId|escape}</div>
									{/if}
								{/foreach}
								{assign var=publicationFormatDoiObject value=$publicationFormat->getData('doiObject')}
								{if $publicationFormatDoiObject}
									{assign var="doiUrl" value=$publicationFormatDoiObject->getData('resolvingUrl')|escape}
									<div class="archive_meta_sub"><strong>{translate key="doi.readerDisplayName"}:</strong> <a href="{$doiUrl}">{$doiUrl}</a></div>
								{/if}
								{if $publicationFormat->getPhysicalFormat()}
									<div class="archive_meta_sub"><strong>{translate key="monograph.publicationFormat.productDimensions"}:</strong> {$publicationFormat->getDimensions()|escape}</div>
								{/if}
							</div>
						</div>
					{/if}
				{/foreach}
			{/if}

			{if $publication->getData('copyrightYear') && $publication->getLocalizedData('copyrightHolder')}
				<div class="archive_meta_row">
					<div class="archive_meta_label">Rights</div>
					<div class="archive_meta_value">
						{translate|escape key="submission.copyrightStatement" copyrightYear=$publication->getData('copyrightYear') copyrightHolder=$publication->getLocalizedData('copyrightHolder')}
					</div>
				</div>
			{/if}

			{if $currentContext->getLocalizedData('licenseTerms') || $publication->getData('licenseUrl')}
				<div class="archive_meta_row">
					<div class="archive_meta_label">{translate key="submission.license"}</div>
					<div class="archive_meta_value">
						{if $ccLicenseBadge}
							{$ccLicenseBadge}
						{elseif $publication->getData('licenseUrl')}
							<a href="{$publication->getData('licenseUrl')|escape}">{translate key="submission.license"}</a>
						{/if}
						{$currentContext->getLocalizedData('licenseTerms')}
					</div>
				</div>
			{/if}

			{call_hook name="Templates::Catalog::Book::Details"}
		</aside>
	</div>
</div>
