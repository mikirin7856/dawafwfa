<?php

class AdvanceBlogCategoryModuleFrontControllerOverride extends AdvanceBlogCategoryModuleFrontController
{
    protected $category;

    protected $show;

    public $meta_title;

    public $meta_description;

    public $meta_keywords;

    protected $post_detail_theme;

    protected $post_detail_layout;

    protected $protocol = 'http://';

    protected $version_folder = 'v6';


    public function init()
    {
        $this->author=false;
        $os = PHP_OS;
        if (!defined('SEPARATOR')) {
            $os = PHP_OS;
            switch ($os) {
                case 'Linux':
                    define('SEPARATOR', '/');
                    break;
                case 'Windows':
                    define('SEPARATOR', '\\');
                    break;
                default:
                    define('SEPARATOR', '/');
                    break;
            }
        }

        ModuleFrontController::init();
        $this->protocol = (Configuration::get('PS_SSL_ENABLED') || Tools::usingSecureMode()) ? 'https://' : 'http://';
        $this->post_detail_theme = (Configuration::get('BLOG_POST_THEME', null, $this->context->shop->id_shop_group, $this->context->shop->id))? Configuration::get('BLOG_POST_THEME', null, $this->context->shop->id_shop_group, $this->context->shop->id) : 'default';
        $this->post_detail_layout = (Configuration::get('BLOG_POST_LAYOUT', null, $this->context->shop->id_shop_group, $this->context->shop->id))? Configuration::get('BLOG_POST_LAYOUT', null, $this->context->shop->id_shop_group, $this->context->shop->id) : 'default';
        if (Tools::version_compare(_PS_VERSION_, '1.7.0.0', '<')) {
            switch ($this->post_detail_layout) {
                case 'default':
                    $this->display_column_left = true;
                    $this->display_column_right = false;
                    break;
                case 'right_column':
                    $this->display_column_left = false;
                    $this->display_column_right = true;
                    break;
                case 'three_column':
                    $this->display_column_left = true;
                    $this->display_column_right = true;
                    break;
                case 'full_width':
                    $this->display_column_left = false;
                    $this->display_column_right = false;
                    break;
                default:
                    $this->display_column_left = true;
                    $this->display_column_right = false;
                    break;
            }
        }

        if (Tools::version_compare(_PS_VERSION_, '1.7.0.0', '>=')) {
            $this->version_folder = 'v7';
        }
        if ($id_category = Tools::getValue('id')) {
            $this->category = new BlogCategories((int)$id_category, $this->context->language->id);
            $this->meta_title = $this->category->category_meta_title;
            $this->meta_keywords = $this->category->category_meta_keywords;
            $this->meta_description = $this->category->category_meta_description;
            if (!Validate::isLoadedObject($this->category) || !$this->category->active) {
                $blog_url = $this->context->link->getModuleLink('advanceblog', 'blog', array());
                Tools::redirect($blog_url);
            }
        } elseif ($id_author = Tools::getValue('id_auth')) {
            $this->author = BlogCategories::checkExistAuthor($id_author);
            if (!$this->author) {
                $blog_url = $this->context->link->getModuleLink('advanceblog', 'blog', array());
                Tools::redirect($blog_url);
            }
        }
    }
}
