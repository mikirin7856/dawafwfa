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
<div id="_desktop_cart">
  <div class="blockcart cart-preview {if $cart.products_count > 0}active{else}inactive{/if}" data-refresh-url="{$refresh_url}">
    <div class="header">
      {if $cart.products_count > 0}
        <a rel="nofollow" aria-label="{l s='Shopping cart link containing %nbProducts% product(s)' sprintf=['%nbProducts%' => $cart.products_count] d='Shop.Theme.Checkout'}" href="{$cart_url}">
      {/if}
        {*<i class="material-icons shopping-cart" aria-hidden="true">shopping_cart</i>
        <span class="hidden-sm-down">{l s='Cart' d='Shop.Theme.Checkout'}</span>*}
        <svg version="1.1" id="Capa_1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px"
   width="22.309px" height="20px" viewBox="0 156.376 22.309 20" enable-background="new 0 156.376 22.309 20" xml:space="preserve" style="vertical-align:middle;">
          <g>
            <path d="M5,174.501c0-1.036,0.839-1.875,1.875-1.875s1.875,0.839,1.875,1.875s-0.839,1.875-1.875,1.875S5,175.536,5,174.501
              L5,174.501z M18.125,172.626c1.036,0,1.875,0.839,1.875,1.875s-0.839,1.875-1.875,1.875l0,0c-1.036,0-1.875-0.839-1.875-1.875
              S17.09,172.626,18.125,172.626z"/>
            <path d="M20.746,157.626H4.692c-0.355-0.75-1.117-1.25-1.977-1.25H0.938c-0.52,0-0.938,0.418-0.938,0.938s0.418,0.938,0.938,0.938
              h1.777c0.152,0,0.281,0.105,0.309,0.254l2.016,10.586c0.25,1.324,1.41,2.285,2.762,2.285h11.262c0.52,0,0.938-0.418,0.938-0.938
              s-0.418-0.938-0.938-0.938H7.801c-0.449,0-0.836-0.32-0.922-0.762l-0.211-1.113h11.27c1.27,0,2.383-0.855,2.715-2.082l1.602-5.949
              C22.524,158.602,21.774,157.626,20.746,157.626z M18.974,165.092c-0.127,0.468-0.553,0.795-1.036,0.795H6.199l-1.242-6.522h15.558
              L18.974,165.092z"/>
          </g>
        </svg>
        <span class="cart-products-count">{$cart.products_count}</span>
      {if $cart.products_count > 0}
        </a>
      {/if}
    </div>
  </div>
</div>
