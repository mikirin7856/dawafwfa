{*
* 2007-2019 PrestaShop
*
* NOTICE OF LICENSE
*
* This source file is subject to the Academic Free License (AFL 3.0)
* that is bundled with this package in the file LICENSE.txt.
* It is also available through the world-wide-web at this URL:
* http://opensource.org/licenses/afl-3.0.php
* If you did not receive a copy of the license and are unable to
* obtain it through the world-wide-web, please send an email
* to license@prestashop.com so we can send you a copy immediately.
*
* DISCLAIMER
*
* Do not edit or add to this file if you wish to upgrade PrestaShop to newer
* versions in the future. If you wish to customize PrestaShop for your
* needs please refer to http://www.prestashop.com for more information.
*
*  @author    PrestaShop SA <contact@prestashop.com>
*  @copyright 2007-2019 PrestaShop SA
*  @license   http://opensource.org/licenses/afl-3.0.php  Academic Free License (AFL 3.0)
*  International Registered Trademark & Property of PrestaShop SA
*}
{capture assign="productClasses"}{if !empty($productClass)}{$productClass}{else}col-xs-12 col-sm-6 col-xl-3{/if}{/capture}
{if isset($categories) AND $categories}
    <div id="homeproductscatabTabContent">
        <h2 class="h1 products-section-title">{l s='Featured categories' mod='homeproductscatab'}</h2>
        <!-- Nav tabs -->
        <ul class="nav nav-tabs" role="tablist">
            {foreach from=$categories item=category name=homeCategories}
                <li class="nav-item">
                    <a class="nav-link{if $smarty.foreach.homeCategories.iteration == 1} active{/if}" data-toggle="tab" href="#tab{$smarty.foreach.homeCategories.iteration|intval}">
                        {$category.name|escape:'htmlall':'UTF-8'}
                    </a>
                </li>
            {/foreach}
        </ul>

        <!-- Tab panes -->
        <div class="tab-content">
            {foreach from=$categories item=category name=homeCategoriesContent}
                <div id="tab{$smarty.foreach.homeCategoriesContent.iteration|intval}" class="tab-pane{if $smarty.foreach.homeCategoriesContent.iteration == 1} active{/if}">
                    <section class="block products_block clearfix">
                        {if isset($category.products) AND $category.products}
                            <div class="products row">
                                {foreach from=$category.products item=product name=homeFeaturedProducts}
                                    {include file="catalog/_partials/miniatures/product.tpl" product=$product  productClasses=$productClasses}
                                {/foreach}
                            </div>
                        {else}
                            <div class="alert alert-info">{l s='No products.' mod='homeproductscatab'}</div>
                        {/if}
                    </section>
                    <div class="text-center enlace-categoria">
                        <a href="{$link->getCategoryLink($category.id_category, $category.link_rewrite)|escape:'html':'UTF-8'}">{l s='See all' mod='homeproductscatab'} <span><img src="{$urls.img_ps_url}cms/derecha.svg" alt="{l s='See all' mod='homeproductscatab'}" width="9" height="16"></span></a>
                    </div>
                </div>
            {/foreach}
        </div>
    </div>
{/if}
