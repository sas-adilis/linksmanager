<?php
/**
 * 2017 IQIT-COMMERCE.COM
 *
 * NOTICE OF LICENSE
 *
 * This file is licenced under the Software License Agreement.
 * With the purchase or the installation of the software in your application
 * you accept the licence agreement
 *
 *  @author    IQIT-COMMERCE.COM <support@iqit-commerce.com>
 *  @copyright 2017 IQIT-COMMERCE.COM
 *  @license   Commercial license (You can not resell or redistribute this software.)
 *
 */

class LinkBlockPresenter
{
    private $link;
    private $language;

    public function __construct(Link $link, Language $language)
    {
        $this->link = $link;
        $this->language = $language;
    }

    public function present(LinkBlock $cmsBlock, $use_custom_title = false ): array
    {
        return array(
            'id' => (int)$cmsBlock->id,
            'title' => $cmsBlock->name[(int)$this->language->id],
            'hook' => (new Hook((int)$cmsBlock->id_hook))->name,
            'position' => $cmsBlock->position,
            'links' => $this->makeLinks($cmsBlock->content, $use_custom_title),
        );
    }

    /**
     * Front office only: the back office must keep listing hidden links.
     */
    public function filterVisibleLinks(array $links, bool $isLogged, int $now): array
    {
        return array_values(array_filter($links, function (array $link) use ($isLogged, $now): bool {
            if ($isLogged && !empty($link['hide_logged'])) {
                return false;
            }

            $from = empty($link['date_from']) ? false : strtotime($link['date_from']);
            if ($from !== false && $now < $from) {
                return false;
            }

            $to = empty($link['date_to']) ? false : strtotime($link['date_to']);

            return $to === false || $now < $to;
        }));
    }

    /**
     * @throws PrestaShopDatabaseException
     * @throws PrestaShopException
     */
    public function makeLinks($content, $use_custom_title = false): array
    {
        foreach ($content as $key => $page) {
            if ($page['type'] == 'custom') {
                $content[$key]['data'] = $this->makeCustomLink($page);
            }
            if ($page['type'] == 'static') {
                $content[$key]['data'] = $this->makeStaticLink($page['id']);
            } elseif ($page['type'] == 'cms_category') {
                $content[$key]['data'] = $this->makeCmsCategoryLink($page['id']);
            } elseif ($page['type'] == 'cms_page') {
                $content[$key]['data'] = $this->makeCmsPageLink($page['id']);
            } elseif ($page['type'] == 'category') {
                $content[$key]['data'] = $this->makeCategoryLink($page['id']);
            } elseif ($page['type'] == 'manufacturer') {
                $content[$key]['data'] = $this->makeManufacturerLink($page['id']);
            }

            if ($use_custom_title && !empty($page['custom_title'][(int)$this->language->id])) {
                $content[$key]['data']['title'] = $page['custom_title'][(int)$this->language->id];
            }

            $content[$key]['css_id'] = $this->makeCssId($page);
        }
        return $content;
    }

    /**
     * Stable identifier for CSS targeting, independent of link position and language.
     */
    private function makeCssId(array $page): string
    {
        if ($page['type'] != 'custom') {
            return Tools::str2url($page['type'] . '-' . $page['id']);
        }

        $idLangDefault = (int) Configuration::get('PS_LANG_DEFAULT');
        $title = $page['title'][$idLangDefault] ?? '';
        $slug = Tools::str2url((string) $title);
        if ($slug === '') {
            $url = $page['url'][$idLangDefault] ?? '';
            $slug = substr(md5((string) $url), 0, 8);
        }

        return 'custom-' . $slug;
    }

    private function makeCategoryLink($id): array
    {
        $cmsLink = array();

        $cat = new Category((int)$id);

        if (null !== $cat->id) {
            $cmsLink = array(
                'title' => $cat->name[(int)$this->language->id],
                'description' => $cat->meta_description[(int)$this->language->id],
                'url' => $cat->getLink(),
            );
        }
        return $cmsLink;
    }

    private function makeManufacturerLink($id): array
    {
        $cmsLink = array();

        $manufacturer = new Manufacturer((int)$id, (int)$this->language->id);

        if (null !== $manufacturer->id) {
            $cmsLink = array(
                'title' => $manufacturer->name,
                'description' => $manufacturer->meta_description,
                'url' => $this->link->getManufacturerLink($manufacturer, null, (int)$this->language->id),
            );
        }
        return $cmsLink;
    }

    private function makeCmsPageLink($cmsId): array
    {
        $cmsLink = array();

        $cms = new CMS((int)$cmsId);
        if (null !== $cms->id) {
            $cmsLink = array(
                'title' => $cms->meta_title[(int)$this->language->id],
                'description' => $cms->meta_description[(int)$this->language->id],
                'url' => $this->link->getCMSLink($cms),
                );
        }
        return $cmsLink;
    }

    /**
     * @throws PrestaShopDatabaseException
     * @throws PrestaShopException
     */
    private function makeCmsCategoryLink($cmsId): array
    {
        $cmsLink = array();

        $cms = new CMSCategory((int)$cmsId);
        if (null !== $cms->id) {
            $cmsLink = array(
                'title' => $cms->name[(int)$this->language->id],
                'description' => $cms->meta_description[(int)$this->language->id],
                'url' => $this->link->getCMSCategoryLink($cms),
                );
        }
        return $cmsLink;
    }

    private function makeCustomLink($page): array
    {
        return array(
                'title' => $page['title'][(int)$this->language->id],
                'url' => $page['url'][(int)$this->language->id],
        );
    }

    private function makeStaticLink($staticId): array
    {
        $meta = Meta::getMetaByPage($staticId, (int)$this->language->id);
        return array(
            'title' => $meta['title'] ?? '',
            'description' => $meta['description'] ?? '',
            'url' => $this->link->getPageLink($staticId, true),
        );
    }
}
