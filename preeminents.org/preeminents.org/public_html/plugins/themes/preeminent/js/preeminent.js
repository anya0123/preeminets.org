/**
 * @file plugins/themes/preeminent/js/preeminent.js
 *
 * Interactive behaviors for the Preeminent Archive theme:
 * - Accessible mobile navigation toggle
 * - Collection category tabs & instant text filtering
 * - Catalog & Search Grid / List view switcher
 * - One-click academic citation copy on Book & Chapter Theater pages
 */
(function ($) {
	$(function () {
		// 1. Mobile navigation accessibility sync
		var $toggle = $('.pkp_site_nav_toggle');
		var $menu = $('.pkp_site_nav_menu');

		if ($toggle.length && $menu.length) {
			$toggle.on('click', function () {
				var isOpen = $menu.hasClass('pkp_site_nav_menu--isOpen');
				$toggle.attr('aria-expanded', isOpen ? 'true' : 'false');
			});

			$(document).on('keydown', function (e) {
				if (e.key === 'Escape' && $menu.hasClass('pkp_site_nav_menu--isOpen')) {
					$menu.removeClass('pkp_site_nav_menu--isOpen');
					$toggle.removeClass('pkp_site_nav_toggle--transform').attr('aria-expanded', 'false').focus();
				}
			});
		}

		// 2. Archive collections filtering (tabs + media bar + header nav + live search)
		var $grid = $('#archiveCollectionGrid');
		if ($grid.length) {
			var $cards = $grid.find('.archive_collection_tile');
			var $filterInput = $('#archiveCollectionFilter');
			var $countBadge = $('#archiveVisibleCollectionCount');
			var $emptyMsg = $('#archiveEmptyFilterMsg');
			var activeCategory = 'all';

			function applyCollectionFilter() {
				var query = ($filterInput.val() || '').toLowerCase().trim();
				var visible = 0;

				$cards.each(function () {
					var $card = $(this);
					var cat = ($card.attr('data-category') || '').toLowerCase();
					var hasItems = $card.attr('data-has-items') === '1';
					var searchHaystack = ($card.attr('data-search') || '').toLowerCase();

					var matchesCategory = true;
					if (activeCategory === 'has-items') {
						matchesCategory = hasItems;
					} else if (activeCategory !== 'all') {
						matchesCategory = cat === activeCategory;
					}

					var matchesQuery = query === '' || searchHaystack.indexOf(query) !== -1;

					if (matchesCategory && matchesQuery) {
						$card.removeAttr('hidden').show();
						visible++;
					} else {
						$card.attr('hidden', 'hidden').hide();
					}
				});

				if ($countBadge.length) {
					$countBadge.text(visible);
				}
				if ($emptyMsg.length) {
					if (visible === 0) {
						$emptyMsg.removeAttr('hidden').show();
					} else {
						$emptyMsg.attr('hidden', 'hidden').hide();
					}
				}
			}

			function setActiveFilter(category) {
				activeCategory = category || 'all';
				$('[data-filter-btn]').removeClass('is-active');
				$('[data-filter-btn="' + activeCategory + '"]').addClass('is-active');
				applyCollectionFilter();
			}

			$(document).on('click', '[data-filter-btn]', function () {
				var targetFilter = $(this).attr('data-filter-btn');
				if (targetFilter) {
					setActiveFilter(targetFilter);
				}
			});

			$(document).on('click', '[data-nav-filter]', function () {
				var targetFilter = $(this).attr('data-nav-filter');
				if (targetFilter) {
					setActiveFilter(targetFilter);
				}
				if ($menu.hasClass('pkp_site_nav_menu--isOpen')) {
					$menu.removeClass('pkp_site_nav_menu--isOpen');
					$toggle.removeClass('pkp_site_nav_toggle--transform').attr('aria-expanded', 'false');
				}
			});

			$filterInput.on('input search', applyCollectionFilter);
		}

		// 3. Catalog & Search Grid / List view switcher
		var $catalogContainer = $('#archiveCatalogView');
		var $viewBtns = $('[data-view-mode]');
		if ($catalogContainer.length && $viewBtns.length) {
			function setCatalogView(mode) {
				var isList = mode === 'list';
				$catalogContainer.toggleClass('is_list_view', isList);
				$viewBtns.each(function () {
					var btnMode = $(this).attr('data-view-mode');
					var active = btnMode === mode;
					$(this).toggleClass('is-active', active).attr('aria-pressed', active ? 'true' : 'false');
				});
				try {
					window.localStorage.setItem('preeminent_catalog_view', mode);
				} catch (err) {
					// Ignore storage restrictions
				}
			}

			var savedMode = null;
			try {
				savedMode = window.localStorage.getItem('preeminent_catalog_view');
			} catch (err) {
				savedMode = null;
			}
			if (savedMode === 'list' || savedMode === 'grid') {
				setCatalogView(savedMode);
			}

			$viewBtns.on('click', function () {
				setCatalogView($(this).attr('data-view-mode') || 'grid');
			});
		}

		// 4. One-click academic citation copy on Book & Chapter pages
		var $citeBtn = $('#archiveCopyCitationBtn');
		if ($citeBtn.length) {
			$citeBtn.on('click', function () {
				var text = $citeBtn.attr('data-citation') || '';
				if (!text) return;
				var $label = $citeBtn.find('span');
				var original = $label.text();

				function markCopied() {
					$label.text('Citation Copied');
					$citeBtn.addClass('is-copied');
					window.setTimeout(function () {
						$label.text(original);
						$citeBtn.removeClass('is-copied');
					}, 2200);
				}

				if (navigator.clipboard && navigator.clipboard.writeText) {
					navigator.clipboard.writeText(text).then(markCopied, function () {
						window.prompt('Copy citation:', text);
					});
				} else {
					window.prompt('Copy citation:', text);
				}
			});
		}
	});
})(jQuery);
