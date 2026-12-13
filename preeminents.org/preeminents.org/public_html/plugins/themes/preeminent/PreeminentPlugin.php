<?php

/**
 * @file plugins/themes/preeminent/PreeminentPlugin.php
 *
 * @class PreeminentPlugin
 *
 * @brief Internet Archive-inspired child theme for preeminents.org extending DefaultThemePlugin.
 */

namespace APP\plugins\themes\preeminent;

use APP\core\Application;
use APP\facades\Repo;
use APP\file\PublicFileManager;
use APP\submission\Collector;
use APP\submission\Submission;
use APP\template\TemplateManager;
use PKP\core\PKPApplication;
use PKP\core\PKPPageRouter;
use PKP\core\PKPSessionGuard;
use PKP\db\DAORegistry;
use PKP\i18n\LocaleConversion;
use PKP\plugins\Hook;
use PKP\plugins\ThemePlugin;
use PKP\security\Role;
use PKP\userGroup\UserGroup;

class PreeminentPlugin extends ThemePlugin
{
    private const COLLECTION_GROUPS = [
        'prp' => 'academic',
        'pse' => 'academic',
        'pmls' => 'academic',
        'phss' => 'academic',
        'pracd' => 'academic',
        'ghre' => 'academic',
        'tpm' => 'periodicals',
        'pnb' => 'periodicals',
        'pijc' => 'periodicals',
        'pgw' => 'stem',
        'ptt' => 'stem',
        'pamw' => 'stem',
        'pwgk' => 'stem',
        'pmm' => 'stem',
        'pwka' => 'stem',
    ];

    /**
     * @copydoc ThemePlugin::isActive()
     */
    public function isActive()
    {
        if (PKPSessionGuard::isSessionDisable()) {
            return true;
        }
        return parent::isActive();
    }

    /**
     * Initialize child theme styles, fonts, scripts, options, archive data, and SEO hooks.
     */
    public function init()
    {
        $this->setParent('defaultthemeplugin');

        $this->addOption('showDescriptionInPressIndex', 'FieldOptions', [
            'label' => __('manager.setup.contextSummary'),
            'options' => [
                [
                    'value' => true,
                    'label' => __('plugins.themes.default.option.showDescriptionInPressIndex.option'),
                ],
            ],
            'default' => true,
        ]);

        $this->addOption('useHomepageImageAsHeader', 'FieldOptions', [
            'label' => __('plugins.themes.default.option.useHomepageImageAsHeader.label'),
            'description' => __('plugins.themes.default.option.useHomepageImageAsHeader.description'),
            'options' => [
                [
                    'value' => true,
                    'label' => __('plugins.themes.default.option.useHomepageImageAsHeader.option'),
                ],
            ],
            'default' => false,
        ]);

        $this->addOption('showCatalogSeriesListing', 'FieldOptions', [
            'label' => __('plugins.themes.default.option.showCatalogSeriesListing.label'),
            'options' => [
                [
                    'value' => true,
                    'label' => __('plugins.themes.default.option.showCatalogSeriesListing.option'),
                ],
            ],
            'default' => false,
        ]);

        $this->addOption('displayStats', 'FieldOptions', [
            'type' => 'radio',
            'label' => __('plugins.themes.default.option.displayStats.label'),
            'options' => [
                [
                    'value' => 'none',
                    'label' => __('plugins.themes.default.option.displayStats.none'),
                ],
                [
                    'value' => 'bar',
                    'label' => __('plugins.themes.default.option.displayStats.bar'),
                ],
                [
                    'value' => 'line',
                    'label' => __('plugins.themes.default.option.displayStats.line'),
                ],
            ],
            'default' => 'none',
        ]);

        $this->removeStyle('font');
        $this->addStyle('font', 'styles/fonts.less');

        $this->modifyStyle('stylesheet', [
            'addLess' => ['styles/preeminent.less'],
            'addLessVariables' => implode("\n", [
                '@bg: #FFFFFF;',
                '@bg-shade: #F4F3EF;',
                '@bg-base: #222222;',
                '@primary: #0071B3;',
                '@primary-lift: #005587;',
                '@text: #222222;',
                '@text-light: #666666;',
                '@bg-border-color: #DCDCDC;',
                '@bg-base-border-color: rgba(255, 255, 255, 0.16);',
                '@font: "Open Sans", "Helvetica Neue", Helvetica, Arial, sans-serif;',
                '@font-heading: "Lora", Georgia, "Times New Roman", serif;',
                '@font-site-title: @font;',
            ]),
        ]);

        $this->addScript('preeminent', 'js/preeminent.js');

        Hook::add('TemplateManager::display', $this->loadArchiveData(...));
        Hook::add('SitemapHandler::createPressSitemap', $this->cleanPressSitemap(...));
    }

    /**
     * Append filemtime revision queries to compiled CSS and theme JS so browser caches
     * refresh immediately after theme updates locally and on production.
     */
    public function initAfter()
    {
        parent::initAfter();

        $request = Application::get()->getRequest();
        $dispatcher = $request->getDispatcher();
        $templateManager = TemplateManager::getManager($request);

        $styleMtime = @filemtime(__DIR__ . '/styles/preeminent.less') ?: 1;
        if ($dispatcher) {
            $versionedCssUrl = $dispatcher->url(
                $request,
                PKPApplication::ROUTE_COMPONENT,
                null,
                'page.PageHandler',
                'css',
                null,
                ['name' => 'stylesheet', 'rev' => $styleMtime]
            );
            $templateManager->addStyleSheet('stylesheet', $versionedCssUrl);
        }

        $jsMtime = @filemtime(__DIR__ . '/js/preeminent.js') ?: 1;
        $templateManager->addJavaScript('preeminent', $this->_getBaseUrl('js/preeminent.js?rev=' . $jsMtime));
    }

    /**
     * Populate archive collection data and SEO metadata before frontend pages render.
     */
    public function loadArchiveData(string $hookName, array $args): bool
    {
        $templateMgr = $args[0];
        $template = $args[1];

        if ($template === 'frontend/pages/indexSite.tpl') {
            $pressDao = DAORegistry::getDAO('PressDAO');
            $presses = $pressDao->getAll(true)->toArray();

            $pressMap = [];
            $pressCounts = [];
            $pressCategories = [];
            $categoryCounts = [
                'all' => count($presses),
                'academic' => 0,
                'periodicals' => 0,
                'stem' => 0,
            ];

            foreach ($presses as $press) {
                $pid = (int) $press->getId();
                $path = strtolower((string) $press->getPath());
                $group = self::COLLECTION_GROUPS[$path] ?? 'academic';
                $pressMap[$pid] = $press;
                $pressCounts[$pid] = 0;
                $pressCategories[$pid] = $group;
                $categoryCounts[$group]++;
            }

            $publishedItems = [];
            $totalItems = 0;
            if (!empty($pressMap)) {
                $submissions = Repo::submission()
                    ->getCollector()
                    ->filterByContextIds(array_keys($pressMap))
                    ->filterByStatus([Submission::STATUS_PUBLISHED])
                    ->orderBy(Collector::ORDERBY_DATE_PUBLISHED, Collector::ORDER_DIR_DESC)
                    ->getMany();

                foreach ($submissions as $submission) {
                    $cid = (int) $submission->getData('contextId');
                    if (isset($pressCounts[$cid])) {
                        $pressCounts[$cid]++;
                    }
                    $totalItems++;
                    if (count($publishedItems) < 12 && isset($pressMap[$cid])) {
                        $publishedItems[] = [
                            'monograph' => $submission,
                            'press' => $pressMap[$cid],
                        ];
                    }
                }
            }

            $hasItemsPressCount = 0;
            foreach ($pressCounts as $count) {
                if ($count > 0) {
                    $hasItemsPressCount++;
                }
            }

            $authorUserGroups = UserGroup::withRoleIds([Role::ROLE_ID_AUTHOR])->get();

            $templateMgr->assign([
                'archivePublishedItems' => $publishedItems,
                'archiveTotalItems' => $totalItems,
                'archivePressCounts' => $pressCounts,
                'archivePressCategories' => $pressCategories,
                'archiveCategoryCounts' => $categoryCounts,
                'archiveHasItemsPressCount' => $hasItemsPressCount,
                'archiveAuthorUserGroups' => $authorUserGroups,
            ]);
        } elseif (str_starts_with($template, 'frontend/pages/')) {
            $request = Application::get()->getRequest();
            $context = $request->getContext();
            if ($context) {
                $count = Repo::submission()
                    ->getCollector()
                    ->filterByContextIds([$context->getId()])
                    ->filterByStatus([Submission::STATUS_PUBLISHED])
                    ->getCount();
                $templateMgr->assign([
                    'archivePressItemCount' => $count,
                    'archiveContextItemCount' => $count,
                ]);
            }

            if ($template === 'frontend/pages/search.tpl') {
                $pressDao = DAORegistry::getDAO('PressDAO');
                $allPresses = $pressDao->getAll(true)->toArray();
                $templateMgr->assign('archiveAllPresses', $allPresses);
            }

            if ($template === 'frontend/pages/book.tpl' && ($submission = $templateMgr->getTemplateVars('publishedSubmission'))) {
                $publication = $submission->getCurrentPublication();
                $isChapter = (bool) $templateMgr->getTemplateVars('isChapterRequest');
                $chapter = $templateMgr->getTemplateVars('chapter');
                $authorsList = ($isChapter && $chapter)
                    ? ($templateMgr->getTemplateVars('chapterAuthors') ?? [])
                    : ($publication->getData('authors') ?? []);
                $names = [];
                foreach ($authorsList as $author) {
                    $fullName = trim((string) $author->getFullName());
                    if ($fullName !== '') {
                        $names[] = $fullName;
                    }
                }
                $authorLine = !empty($names) ? implode('; ', $names) : 'Preeminent Welfare Society (R) India';
                $datePub = $publication->getData('datePublished');
                $year = $datePub ? date('Y', strtotime((string) $datePub)) : date('Y');
                $titleText = ($isChapter && $chapter)
                    ? trim(strip_tags((string) $chapter->getLocalizedFullTitle()))
                    : trim(strip_tags((string) $publication->getLocalizedFullTitle()));
                $pressName = $context ? (string) $context->getLocalizedName() : 'Preeminent Digital Archive';
                $citationUrl = ($isChapter && $chapter && $context)
                    ? $request->url($context->getPath(), 'catalog', 'book', [$submission->getBestId(), 'chapter', $chapter->getSourceChapterId()])
                    : ($context ? $request->url($context->getPath(), 'catalog', 'book', [$submission->getBestId()]) : '');
                $citationText = sprintf('%s (%s). %s. %s. %s', $authorLine, $year, $titleText, $pressName, $citationUrl);
                $templateMgr->assign([
                    'archiveCitationText' => trim($citationText),
                    'archiveCoverFullUrl' => $publication->getLocalizedCoverImageUrl($submission->getData('contextId')),
                ]);
            }
        }

        if (str_starts_with($template, 'frontend/pages/')) {
            $this->assignSeoMetadata($templateMgr, $template);
        }

        return false;
    }

    /**
     * Remove login and registration utility URLs from XML sitemaps to match noindex directives.
     */
    public function cleanPressSitemap(string $hookName, array $args): bool
    {
        /** @var \DOMDocument $doc */
        $doc = $args[0];
        $xpath = new \DOMXPath($doc);
        foreach (iterator_to_array($doc->getElementsByTagName('url')) as $urlNode) {
            $locNode = $urlNode->getElementsByTagName('loc')->item(0);
            $loc = $locNode ? $locNode->textContent : '';
            if (preg_match('#/(login|user/register)(/|\?|$)#i', $loc)) {
                $urlNode->parentNode?->removeChild($urlNode);
            }
        }

        return false;
    }

    /**
     * Compute canonical URL, meta description, Open Graph, Twitter Card, robots, and JSON-LD data.
     */
    private function assignSeoMetadata($templateMgr, string $template): void
    {
        $request = Application::get()->getRequest();
        $router = $request->getRouter();
        $context = $request->getContext();
        $site = $request->getSite();
        $baseUrl = rtrim($request->getBaseUrl(), '/');
        $siteTitle = $site ? (string) $site->getLocalizedTitle() : 'Preeminent Welfare Society (R) India';

        $requestedPage = $router instanceof PKPPageRouter ? $router->getRequestedPage($request) : 'index';
        $requestedOp = $router instanceof PKPPageRouter ? $router->getRequestedOp($request) : 'index';
        $requestedArgs = $router instanceof PKPPageRouter ? $router->getRequestedArgs($request) : [];

        $publicFileManager = new PublicFileManager();
        $siteLogo = $site ? $site->getLocalizedData('pageHeaderTitleImage') : null;
        $siteLogoUrl = !empty($siteLogo['uploadName'])
            ? $baseUrl . '/' . $publicFileManager->getSiteFilesPath() . '/' . rawurlencode($siteLogo['uploadName'])
            : '';

        // Default SEO values
        $canonicalUrl = $baseUrl . '/';
        $ogType = 'website';
        $ogImage = $siteLogoUrl;
        $seoTitle = $siteTitle;
        $metaDescription = 'Open-access digital library and monograph archive by Preeminent Welfare Society (R) India across 15 academic, periodical, and STEM publishing collections.';
        $robots = 'index, follow';
        $jsonLd = null;

        if ($requestedPage === 'search' || $requestedPage === 'login' || $requestedPage === 'user' || ($requestedPage === 'about' && $requestedOp === 'aboutThisPublishingSystem') || !empty($_GET['query'])) {
            $robots = 'noindex, follow';
        }

        if ($context) {
            $pressName = (string) $context->getLocalizedName();
            $pressUrl = $request->url($context->getPath());
            $pressLogo = $context->getLocalizedData('pageHeaderLogoImage');
            $pressThumb = $context->getLocalizedData('pressThumbnail');
            if (!empty($pressLogo['uploadName'])) {
                $ogImage = $baseUrl . '/' . $publicFileManager->getContextFilesPath($context->getId()) . '/' . rawurlencode($pressLogo['uploadName']);
            } elseif (!empty($pressThumb['uploadName'])) {
                $ogImage = $baseUrl . '/' . $publicFileManager->getContextFilesPath($context->getId()) . '/' . rawurlencode($pressThumb['uploadName']);
            }

            $pressDescRaw = (string) ($context->getLocalizedData('searchDescription')
                ?: $context->getLocalizedData('description')
                ?: $context->getLocalizedData('about')
                ?: $pressName);
            $pressDesc = $this->truncatePlainText($pressDescRaw, 160);

            if ($template === 'frontend/pages/book.tpl' && ($submission = $templateMgr->getTemplateVars('publishedSubmission'))) {
                $publication = $submission->getCurrentPublication();
                $isChapter = (bool) $templateMgr->getTemplateVars('isChapterRequest');
                $chapter = $templateMgr->getTemplateVars('chapter');

                if ($publication->getData('status') !== Submission::STATUS_PUBLISHED) {
                    $robots = 'noindex, nofollow';
                }

                $bookTitle = $isChapter && $chapter
                    ? (string) $chapter->getLocalizedFullTitle()
                    : (string) $publication->getLocalizedFullTitle();
                $seoTitle = $bookTitle . ' | ' . $pressName;
                $ogType = 'book';
                $canonicalArgs = $isChapter && $chapter
                    ? [$submission->getBestId(), 'chapter', $chapter->getSourceChapterId()]
                    : [$submission->getBestId()];
                $canonicalUrl = $request->url($context->getPath(), 'catalog', 'book', $canonicalArgs);

                $abstract = $isChapter && $chapter
                    ? (string) $chapter->getLocalizedData('abstract')
                    : (string) $publication->getLocalizedData('abstract');
                $authorList = $publication->getData('authors') ?? [];
                $authorNames = [];
                foreach ($authorList as $author) {
                    $name = trim((string) $author->getFullName());
                    if ($name !== '') {
                        $authorNames[] = ['@type' => 'Person', 'name' => $name];
                    }
                }

                $metaDescription = $abstract !== ''
                    ? $this->truncatePlainText($abstract, 160)
                    : $this->truncatePlainText("{$bookTitle} — published in {$pressName} on Preeminent Digital Archive.", 160);

                $coverUrl = $publication->getLocalizedCoverImageUrl($context->getId());
                if ($coverUrl) {
                    $ogImage = $coverUrl;
                }

                $pubLocale = $publication->getData('locale') ?: 'en';
                $bookSchema = [
                    '@type' => 'Book',
                    '@id' => $canonicalUrl,
                    'name' => $bookTitle,
                    'url' => $canonicalUrl,
                    'inLanguage' => LocaleConversion::toBcp47($pubLocale),
                    'description' => $metaDescription,
                    'publisher' => [
                        '@type' => 'Organization',
                        'name' => $pressName,
                    ],
                    'isPartOf' => [
                        '@type' => 'Collection',
                        'name' => $pressName,
                        'url' => $pressUrl,
                    ],
                ];
                if ($datePublished = $publication->getData('datePublished')) {
                    $bookSchema['datePublished'] = date('Y-m-d', strtotime((string) $datePublished));
                }
                if ($ogImage) {
                    $bookSchema['image'] = $ogImage;
                }
                if (!empty($authorNames)) {
                    $bookSchema['author'] = $authorNames;
                }

                $jsonLd = [
                    '@context' => 'https://schema.org',
                    '@graph' => [
                        $bookSchema,
                        $this->buildBreadcrumbSchema([
                            ['name' => $siteTitle, 'url' => $baseUrl . '/'],
                            ['name' => $pressName, 'url' => $pressUrl],
                            ['name' => 'Catalog', 'url' => $request->url($context->getPath(), 'catalog')],
                            ['name' => $bookTitle, 'url' => $canonicalUrl],
                        ]),
                    ],
                ];
            } else {
                $canonicalUrl = ($requestedPage === '' || $requestedPage === 'index')
                    ? $pressUrl
                    : $request->url($context->getPath(), $requestedPage, $requestedOp !== 'index' ? $requestedOp : null, $requestedArgs);

                $pageTitle = trim(strip_tags((string) $templateMgr->getTemplateVars('pageTitleTranslated')));
                if ($pageTitle !== '' && $pageTitle !== $pressName) {
                    $seoTitle = $pageTitle . ' | ' . $pressName;
                } else {
                    $seoTitle = $pressName . ' | ' . $siteTitle;
                }
                $metaDescription = $pressDesc;

                $breadcrumbs = [
                    ['name' => $siteTitle, 'url' => $baseUrl . '/'],
                    ['name' => $pressName, 'url' => $pressUrl],
                ];
                if ($requestedPage !== '' && $requestedPage !== 'index' && $pageTitle !== '') {
                    $breadcrumbs[] = ['name' => $pageTitle, 'url' => $canonicalUrl];
                }

                $jsonLd = [
                    '@context' => 'https://schema.org',
                    '@graph' => [
                        [
                            '@type' => 'CollectionPage',
                            '@id' => $canonicalUrl,
                            'name' => $seoTitle,
                            'description' => $metaDescription,
                            'url' => $canonicalUrl,
                            'publisher' => [
                                '@type' => 'Organization',
                                'name' => 'Preeminent Welfare Society (R) India',
                                'url' => $baseUrl . '/',
                            ],
                        ],
                        $this->buildBreadcrumbSchema($breadcrumbs),
                    ],
                ];
            }
        } else {
            // Site-level pages (root portal / or site search/login/register)
            if ($requestedPage !== '' && $requestedPage !== 'index') {
                $canonicalUrl = $request->url('index', $requestedPage, $requestedOp !== 'index' ? $requestedOp : null, $requestedArgs);
                $pageTitle = trim(strip_tags((string) $templateMgr->getTemplateVars('pageTitleTranslated')));
                $seoTitle = $pageTitle !== '' ? $pageTitle . ' | ' . $siteTitle : $siteTitle;
            } else {
                $seoTitle = $siteTitle . ' — Open-Access Digital Library & Research Archive';
                $orgSchema = [
                    '@type' => 'Organization',
                    '@id' => $baseUrl . '/#organization',
                    'name' => $siteTitle,
                    'url' => $baseUrl . '/',
                ];
                if ($siteLogoUrl) {
                    $orgSchema['logo'] = $siteLogoUrl;
                }
                $jsonLd = [
                    '@context' => 'https://schema.org',
                    '@graph' => [
                        $orgSchema,
                        [
                            '@type' => 'WebSite',
                            '@id' => $baseUrl . '/#website',
                            'name' => $siteTitle,
                            'url' => $baseUrl . '/',
                            'description' => $metaDescription,
                            'publisher' => ['@id' => $baseUrl . '/#organization'],
                            'potentialAction' => [
                                '@type' => 'SearchAction',
                                'target' => $baseUrl . '/index.php/index/search/search?query={search_term_string}',
                                'query-input' => 'required name=search_term_string',
                            ],
                        ],
                    ],
                ];
            }
        }

        $hasCoreSearchDescription = $context
            && ($requestedPage === '' || $requestedPage === 'index')
            && (string) $context->getLocalizedData('searchDescription') !== '';

        $templateMgr->assign([
            'seoTitle' => $seoTitle,
            'seoDescription' => $metaDescription,
            'seoEmitDescription' => !$hasCoreSearchDescription,
            'seoCanonicalUrl' => $canonicalUrl,
            'seoRobots' => $robots,
            'seoOgType' => $ogType,
            'seoOgImage' => $ogImage,
            'seoSiteName' => $siteTitle,
            'seoJsonLd' => $jsonLd ? json_encode($jsonLd, JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE | JSON_HEX_TAG | JSON_HEX_AMP) : '',
        ]);
    }

    private function buildBreadcrumbSchema(array $items): array
    {
        $list = [];
        foreach (array_values($items) as $idx => $item) {
            $list[] = [
                '@type' => 'ListItem',
                'position' => $idx + 1,
                'name' => $item['name'],
                'item' => $item['url'],
            ];
        }
        return [
            '@type' => 'BreadcrumbList',
            'itemListElement' => $list,
        ];
    }

    private function truncatePlainText(string $html, int $maxLength = 160): string
    {
        $text = strip_tags(html_entity_decode($html, ENT_QUOTES | ENT_HTML5, 'UTF-8'));
        $text = trim((string) preg_replace('/\s+/u', ' ', $text));
        if ($text === '' || mb_strlen($text, 'UTF-8') <= $maxLength) {
            return $text;
        }
        $slice = mb_substr($text, 0, $maxLength - 1, 'UTF-8');
        $lastSpace = mb_strrpos($slice, ' ', 0, 'UTF-8');
        if ($lastSpace !== false && $lastSpace > 80) {
            $slice = mb_substr($slice, 0, $lastSpace, 'UTF-8');
        }
        return rtrim($slice, ".,;:- ") . '…';
    }

    /**
     * @copydoc Plugin::getContextSpecificPluginSettingsFile()
     */
    public function getContextSpecificPluginSettingsFile()
    {
        return $this->getPluginPath() . '/settings.xml';
    }

    /**
     * @copydoc Plugin::getInstallSitePluginSettingsFile()
     */
    public function getInstallSitePluginSettingsFile()
    {
        return $this->getPluginPath() . '/settings.xml';
    }

    /**
     * @copydoc Plugin::getDisplayName()
     */
    public function getDisplayName()
    {
        return __('plugins.themes.preeminent.name');
    }

    /**
     * @copydoc Plugin::getDescription()
     */
    public function getDescription()
    {
        return __('plugins.themes.preeminent.description');
    }
}
