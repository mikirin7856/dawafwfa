{**
 * 2007-2020 PrestaShop SA and Contributors
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License 3.0 (AFL-3.0)
 * that is bundled with this package in the file LICENSE.txt.
 * It is also available through the world-wide-web at this URL:
 * https://opensource.org/licenses/AFL-3.0
 * If you did not receive a copy of the license and are unable to
 * obtain it through the world-wide-web, please send an email
 * to license@prestashop.com so we can send you a copy immediately.
 *
 * DISCLAIMER
 *
 * Do not edit or add to this file if you wish to upgrade PrestaShop to newer
 * versions in the future. If you wish to customize PrestaShop for your
 * needs please refer to https://www.prestashop.com for more information.
 *
 * @author    PrestaShop SA <contact@prestashop.com>
 * @copyright 2007-2020 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 * International Registered Trademark & Property of PrestaShop SA
 *}
<div class="search-cont">
  <a data-toggle="collapse" href="#search_widget" role="button" aria-expanded="false" aria-controls="search_widget">
    {*<i class="material-icons search" aria-hidden="true">search</i>*}
    <svg version="1.1" id="Capa_1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px"
   width="17.997px" height="18px" viewBox="1 125.305 17.997 18" enable-background="new 1 125.305 17.997 18" xml:space="preserve">
      <path d="M15.623,132.616c0,1.613-0.524,3.104-1.406,4.313l4.45,4.454c0.439,0.439,0.439,1.153,0,1.592s-1.153,0.439-1.592,0
  l-4.45-4.454c-1.209,0.886-2.7,1.406-4.313,1.406c-4.039,0-7.312-3.273-7.312-7.312c0-4.039,3.272-7.312,7.312-7.312
  C12.35,125.305,15.623,128.577,15.623,132.616z M8.312,137.678c2.794,0,5.062-2.267,5.062-5.062s-2.267-5.062-5.062-5.062
  s-5.062,2.268-5.062,5.062S5.517,137.678,8.312,137.678z"/>
    </svg>
  </a>
<div id="search_widget" class="search-widgets collapse" data-search-controller-url="{$search_controller_url}">
  <form method="get" action="{$search_controller_url}">
    <input type="hidden" name="controller" value="search">
    {*<i class="material-icons search" aria-hidden="true">search</i>*}
    <input type="text" name="s" value="{$search_string}" placeholder="{l s='Search our catalog' d='Shop.Theme.Catalog'}" aria-label="{l s='Search' d='Shop.Theme.Catalog'}">
    <i class="material-icons clear" aria-hidden="true">clear</i>
  </form>
</div>
</div>
