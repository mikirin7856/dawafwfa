<?php
/**
 * Copyright ETS Software Technology Co., Ltd
 *
 * NOTICE OF LICENSE
 *
 * This file is not open source! Each license that you purchased is only available for 1 website only.
 * If you want to use this file on more websites (or projects), you need to purchase additional licenses.
 * You are not allowed to redistribute, resell, lease, license, sub-license or offer our resources to any third party.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future.
 *
 * @author ETS Software Technology Co., Ltd
 * @copyright  ETS Software Technology Co., Ltd
 * @license    Valid for 1 website (or project) for each purchase of license
 */
if (!defined('_PS_VERSION_')) {
    exit;
}
/**
 * Class FrontController.
 */
class FrontController extends FrontControllerCore
{
    /**
     * @var string[] Adds excluded `$_GET` keys for redirection
     */
    /*
    * module: ets_seo
    * date: 2024-06-25 10:12:56
    * version: 2.9.4
    */
    protected $redirectionExtraExcludedKeys = ['rewrite', 'category'];
    /*
    * module: ets_seo
    * date: 2024-06-25 10:12:56
    * version: 2.9.4
    */
    protected function redirect()
    {
        if (Module::isEnabled('ets_seo')) {
            Hook::exec('actionFrontControllerRedirectBefore', ['redirect_after' => $this->redirect_after, 'controller' => $this]);
        }
        parent::redirect();
    }

    protected function getAlternativeLangsUrl()
    {
        $alternativeLangs = [];
        $languages = Language::getLanguages(true, $this->context->shop->id);

        if (count($languages) < 2) {
            // No need to display alternative lang if there is only one enabled
            return $alternativeLangs;
        }

        foreach ($languages as $lang) {
            $langUrl = $this->context->link->getLanguageLink($lang['id_lang']);

            $url_parts = parse_url($langUrl);
            if (isset($url_parts['query'])) {
                parse_str($url_parts['query'], $params);
                unset($params['rewrite']);
                unset($params['module']);
                unset($params['back']);
                $url_parts['query'] = http_build_query($params);
                $langUrl = $url_parts['scheme'] . '://' . $url_parts['host'] . $url_parts['path'];
                if (!empty($url_parts['query'])) {
                    $langUrl .= '?' . $url_parts['query'];
                }
            }

            if ((int)Tools::getValue('page') > 1) {
                $langUrl .= (strpos($langUrl, '?') !== false ? '&' : '?') . 'page=' . (int)Tools::getValue('page');
            }

            /*if( $_SERVER['REMOTE_ADDR'] == '46.6.50.31' )
            {
                dump($langUrl);
                dump($this->sanitizeUrl($langUrl));
            }*/

            $alternativeLangs[$lang['language_code']] = $langUrl;
        }

        return $alternativeLangs;
    }
}
