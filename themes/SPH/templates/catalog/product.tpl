{**
 * Copyright since 2007 PrestaShop SA and Contributors
 * PrestaShop is an International Registered Trademark & Property of PrestaShop SA
 *
 * NOTICE OF LICENSE
 *
 * This source file is subject to the Academic Free License 3.0 (AFL-3.0)
 * that is bundled with this package in the file LICENSE.md.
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
 * needs please refer to https://devdocs.prestashop.com/ for more information.
 *
 * @author    PrestaShop SA and Contributors <contact@prestashop.com>
 * @copyright Since 2007 PrestaShop SA and Contributors
 * @license   https://opensource.org/licenses/AFL-3.0 Academic Free License 3.0 (AFL-3.0)
 *}
{extends file=$layout}

{block name='head' append}
  <meta property="og:type" content="product">
  {if $product.cover}
    <meta property="og:image" content="{$product.cover.large.url}">
  {/if}

  {if $product.show_price}
    <meta property="product:pretax_price:amount" content="{$product.price_tax_exc}">
    <meta property="product:pretax_price:currency" content="{$currency.iso_code}">
    <meta property="product:price:amount" content="{$product.price_amount}">
    <meta property="product:price:currency" content="{$currency.iso_code}">
  {/if}
  {if isset($product.weight) && ($product.weight != 0)}
  <meta property="product:weight:value" content="{$product.weight}">
  <meta property="product:weight:units" content="{$product.weight_unit}">
  {/if}
{/block}

{block name='head_microdata_special'}
  {include file='_partials/microdata/product-jsonld.tpl'}
{/block}

{block name='content'}

  <section id="main">
    <meta content="{$product.url}">

    <div class="row product-container js-product-container">
      <div class="col-md-6">
        {block name='page_content_container'}
          <section class="page-content" id="content">
            {block name='page_content'}
              {include file='catalog/_partials/product-flags.tpl'}

              {block name='product_cover_thumbnails'}
                {include file='catalog/_partials/product-cover-thumbnails.tpl'}
              {/block}
              <div class="scroll-box-arrows">
                <i class="material-icons left">&#xE314;</i>
                <i class="material-icons right">&#xE315;</i>
              </div>

              {if $product.default_image && $product.sph_product_type == 'fotomural' && $plantilla_imagen_producto_exists}
                <div class="product-cover">
                  <img
                    class="js-qv-product-cover img-fluid"
                    src="{$urls.base_url}{$product.default_image.id_image}/{Tools::str2url($product.name)}.jpg"
                    loading="lazy"
                    width="{$product.default_image.bySize.large_default.width}"
                    height="{$product.default_image.bySize.large_default.height}"
                  >
                </div>
              {/if}

            {/block}
          </section>
        {/block}
        </div>
        <div class="col-md-6">
          {block name='page_header_container'}
            {block name='page_header'}
              <h1 class="h1">
                {block name='page_title'}
                  {if $product.id_parent_muestra == 1 && isset($smarty.get.producto) && !empty($product.producto_original)}
                    <small>{$product.name}</small><br/>
                    {$product.producto_original.name}
                  {else}
                    {$product.name}
                  {/if}
                {/block}
              </h1>
            {/block}
          {/block}
          
          {* detalles *}
          {if isset($product.reference_to_display) && $product.reference_to_display neq ''}
            <div class="product-reference">
              <label class="label">{l s='Reference' d='Shop.Theme.Catalog'}: </label>
              <span>{$product.reference_to_display}</span>
            </div>
          {/if}

          {block name='product_additional_info'}
            {include file='catalog/_partials/product-additional-info.tpl'}
          {/block}
          {* fin detalles *}

          {block name='product_prices'}
            {include file='catalog/_partials/product-prices.tpl'}
          {/block}

          <div class="product-information">
            {block name='product_description_short'}
              {if $product.description_short != ''}
                <div id="product-description-short-{$product.id}" class="product-description">{$product.description_short nofilter}</div>
              {/if}
            {/block}

            {hook h='displayCalculadoraProduct' product=$product}

            {if $product.is_customizable && count($product.customizations.fields) && $product.tipo_calculadora == ''}
              {block name='product_customization'}
                {include file="catalog/_partials/product-customization.tpl" customizations=$product.customizations}
              {/block}
            {/if}

            <div class="product-actions js-product-actions">
              {block name='product_buy'}
                <form action="{$urls.pages.cart}" method="post" id="add-to-cart-or-refresh">
                  <input type="hidden" name="token" value="{$static_token}">
                  <input type="hidden" name="id_product" value="{$product.id}" id="product_page_product_id">
                  <input type="hidden" name="id_customization" value="{$product.id_customization}" id="product_customization_id" class="js-product-customization-id">
                  <input type="hidden" name="sph_product_type" id="sph_product_type" value="{$product.sph_product_type}" />
                  <input type="hidden" name="tipo_calculadora" id="tipo_calculadora" value="{$product.tipo_calculadora}" />
                  {if isset($smarty.get.producto)}
                    <input type="hidden" name="producto" id="producto" value="{$smarty.get.producto}" />
                  {/if}

                  {block name='product_variants'}
                    {include file='catalog/_partials/product-variants.tpl'}
                  {/block}

                  {block name='product_pack'}
                    {if $packItems}
                      <section class="product-pack">
                        <p class="h4">{l s='This pack contains' d='Shop.Theme.Catalog'}</p>
                        {foreach from=$packItems item="product_pack"}
                          {block name='product_miniature'}
                            {include file='catalog/_partials/miniatures/pack-product.tpl' product=$product_pack showPackProductsPrice=$product.show_price}
                          {/block}
                        {/foreach}
                    </section>
                    {/if}
                  {/block}

                  {block name='product_discounts'}
                    {include file='catalog/_partials/product-discounts.tpl'}
                  {/block}

                  <div class="product-price h5">
                    <div class="current-price">
                      <span class="current-price-value">{l s='Final price' d='Shop.Theme.Catalog'}:</span> 
                      <span class="current-price-value" id="final-price" content="{$product.rounded_display_price}">
                        {if $product.sph_product_type == '' || $product.sph_product_type == 'papelpintado'}
                          {$product.price}
                        {elseif $product.sph_product_type == 'fotomural'}
                          {$product.unit_price_full|replace:' m2':'/m2'}
                        {/if}
                      </span>
                    </div>
                  </div>

                  {block name='product_add_to_cart'}
                    {include file='catalog/_partials/product-add-to-cart.tpl'}
                  {/block}

                  {* Input to refresh product HTML removed, block kept for compatibility with themes *}
                  {block name='product_refresh'}{/block}
                </form>
              {/block}

            </div>

            {block name='hook_display_reassurance'}
              {hook h='displayReassurance'}
            {/block}

            <div class="separacion-prod"></div>

            {block name='muestra'}
              {if $product.producto_muestra && ($product.sph_product_type == 'fotomural' || $product.sph_product_type == 'papelpintado' || $product.tipo_calculadora == 'fotomural' || $product.tipo_calculadora == 'papelpintado')}
                {capture name='custom_price'}{hook h='displayProductPriceBlock' product=$product.producto_muestra type='custom_price' hook_origin='product_sheet'}{/capture}
                {if '' !== $smarty.capture.custom_price}
                  {assign var="precio_muestra" value=''}
                  {$precio_muestra = $smarty.capture.custom_price}
                {else}
                  {assign var="precio_muestra" value=''}
                  {$precio_muestra = $product.producto_muestra.price}
                {/if}
                <div class="muestra">
                  <p>{l s='If you prefer, you can get a sample of the product for %s:' d='Shop.Theme.Catalog' sprintf=[$precio_muestra]}</p>
                  <a href="{$product.producto_muestra.link}" class="boton-muestra" rel="nofollow">
                    <svg version="1.1" id="Capa_1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px" width="22px" height="22px" viewBox="0 0 22 22" enable-background="new 0 0 22 22" xml:space="preserve">
                      <path fill="#FFFFFF" d="M0,19.25C0,20.767,1.233,22,2.75,22h9.625c1.517,0,2.75-1.233,2.75-2.75V16.5h-5.5c-2.277,0-4.125-1.848-4.125-4.125v-5.5 H2.75C1.233,6.875,0,8.108,0,9.625V19.25z M9.625,15.125h9.625c1.517,0,2.75-1.233,2.75-2.75V2.75C22,1.233,20.767,0,19.25,0H9.625 c-1.517,0-2.75,1.233-2.75,2.75v9.625C6.875,13.892,8.108,15.125,9.625,15.125z"/>
                    </svg> {l s='Get a sample' d='Shop.Theme.Catalog'}<i class="material-icons">&#xE315;</i></a>
                </div>
              {/if}
            {/block}
        </div>
      </div> 
    </div>
    {block name='product_tabs'}
      <div class="tabs">
        <ul class="nav nav-tabs" role="tablist">
          {if $product.description && $product.description != ''}
            <li class="nav-item">
              <a
                 class="nav-link{if $product.description} active js-product-nav-active{/if}"
                 data-toggle="tab"
                 href="#description"
                 role="tab"
                 aria-controls="description"
                 {if $product.description} aria-selected="true"{/if}>{l s='Description' d='Shop.Theme.Catalog'}</a>
            </li>
          {/if}
          {*<li class="nav-item">
            <a
              class="nav-link{if !$product.description} active js-product-nav-active{/if}"
              data-toggle="tab"
              href="#product-details"
              role="tab"
              aria-controls="product-details"
              {if !$product.description} aria-selected="true"{/if}>{l s='Product Details' d='Shop.Theme.Catalog'}</a>
          </li>*}
          {if $product.attachments}
            <li class="nav-item">
              <a
                class="nav-link"
                data-toggle="tab"
                href="#attachments"
                role="tab"
                aria-controls="attachments">{l s='Attachments' d='Shop.Theme.Catalog'}</a>
            </li>
          {/if}
          {foreach from=$product.extraContent item=extra key=extraKey}
            <li class="nav-item">
              <a
                class="nav-link"
                data-toggle="tab"
                href="#extra-{$extraKey}"
                role="tab"
                aria-controls="extra-{$extraKey}">{$extra.title}</a>
            </li>
          {/foreach}
        </ul>

        <div class="tab-content" id="tab-content">
          {if $product.description && $product.description != ''}
            <div class="tab-pane fade in{if $product.description} active js-product-tab-active{/if}" id="description" role="tabpanel">
              {block name='product_description'}
                <div class="product-description">{$product.description nofilter}</div>
              {/block}
            </div>
          {/if}

          {*{block name='product_details'}
            {include file='catalog/_partials/product-details.tpl'}
          {/block}*}

          {block name='product_attachments'}
            {if $product.attachments}
              <div class="tab-pane fade in" id="attachments" role="tabpanel">
                <section class="product-attachments">
                  <p class="h5 text-uppercase">{l s='Download' d='Shop.Theme.Actions'}</p>
                  {foreach from=$product.attachments item=attachment}
                    <div class="attachment">
                      <h4><a href="{url entity='attachment' params=['id_attachment' => $attachment.id_attachment]}">{$attachment.name}</a></h4>
                      <p>{$attachment.description}</p>
                      <a href="{url entity='attachment' params=['id_attachment' => $attachment.id_attachment]}">
                        {l s='Download' d='Shop.Theme.Actions'} ({$attachment.file_size_formatted})
                      </a>
                    </div>
                  {/foreach}
                </section>
              </div>
            {/if}
          {/block}

          {foreach from=$product.extraContent item=extra key=extraKey}
            <div class="tab-pane fade in {$extra.attr.class}" id="extra-{$extraKey}" role="tabpanel" {foreach $extra.attr as $key => $val} {$key}="{$val}"{/foreach}>
              {$extra.content nofilter}
            </div>
          {/foreach}
        </div>
      </div>
    {/block}
    {block name='product_accessories'}
      {if $accessories}
        <section class="product-accessories clearfix">
          <p class="h5 text-uppercase">{l s='You might also like' d='Shop.Theme.Catalog'}</p>
          <div class="products row">
            {foreach from=$accessories item="product_accessory" key="position"}
              {block name='product_miniature'}
                {include file='catalog/_partials/miniatures/product.tpl' product=$product_accessory position=$position productClasses="col-xs-12 col-sm-6 col-lg-4 col-xl-3"}
              {/block}
            {/foreach}
          </div>
        </section>
      {/if}
    {/block}

    {block name='product_footer'}
      {hook h='displayFooterProduct' product=$product category=$category}
    {/block}

    {*block name='product_images_modal'}
      {include file='catalog/_partials/product-images-modal.tpl'}
    {/block*}

    {block name='page_footer_container'}
      <footer class="page-footer">
        {block name='page_footer'}
          <!-- Footer content -->
        {/block}
      </footer>
    {/block}
  </section>

{/block}
