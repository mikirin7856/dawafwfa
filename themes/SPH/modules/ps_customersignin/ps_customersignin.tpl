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
<div id="_desktop_user_info">
  <div class="user-info">
    {if $logged}
      {*<a
        class="logout hidden-sm-down"
        href="{$urls.actions.logout}"
        rel="nofollow"
      >
        <i class="material-icons">&#xE7FF;</i>
        {l s='Sign out' d='Shop.Theme.Actions'}
      </a>*}
      <a
        class="account"
        href="{$urls.pages.my_account}"
        title="{l s='View my customer account' d='Shop.Theme.Customeraccount'}"
        rel="nofollow"
      >
        {*<i class="material-icons hidden-md-up logged">&#xE7FF;</i>
        {*<span class="hidden-sm-down">{$customerName}</span>*}
        <svg version="1.1" id="Capa_1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px"
   width="17.5px" height="20px" viewBox="1.061 81.846 17.5 20" enable-background="new 1.061 81.846 17.5 20" xml:space="preserve" style="vertical-align: middle;">
        <path d="M11.686,93.721h-3.75c-3.797,0-6.875,3.078-6.875,6.875c0,0.69,0.56,1.25,1.25,1.25h15c0.69,0,1.25-0.56,1.25-1.25
          C18.561,96.8,15.483,93.721,11.686,93.721z M2.974,99.971c0.309-2.465,2.415-4.375,4.961-4.375h3.75
          c2.545,0,4.652,1.912,4.961,4.375H2.974z M9.811,91.846c2.761,0,5-2.239,5-5s-2.239-5-5-5s-5,2.239-5,5
          C4.811,89.608,7.049,91.846,9.811,91.846z M9.811,83.721c1.723,0,3.125,1.402,3.125,3.125s-1.402,3.125-3.125,3.125
          s-3.125-1.402-3.125-3.125C6.686,85.123,8.088,83.721,9.811,83.721z"/>
        </svg>
      </a>
    {else}
      <a
        href="{$urls.pages.my_account}"
        title="{l s='Log in to your customer account' d='Shop.Theme.Customeraccount'}"
        rel="nofollow"
      >
        {*<i class="material-icons">&#xE7FF;</i>*}
        {*<span class="hidden-sm-down">{l s='Sign in' d='Shop.Theme.Actions'}</span>*}
        <svg version="1.1" id="Capa_1" xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" x="0px" y="0px"
   width="17.5px" height="20px" viewBox="1.061 81.846 17.5 20" enable-background="new 1.061 81.846 17.5 20" xml:space="preserve" style="vertical-align: middle;">
        <path d="M11.686,93.721h-3.75c-3.797,0-6.875,3.078-6.875,6.875c0,0.69,0.56,1.25,1.25,1.25h15c0.69,0,1.25-0.56,1.25-1.25
          C18.561,96.8,15.483,93.721,11.686,93.721z M2.974,99.971c0.309-2.465,2.415-4.375,4.961-4.375h3.75
          c2.545,0,4.652,1.912,4.961,4.375H2.974z M9.811,91.846c2.761,0,5-2.239,5-5s-2.239-5-5-5s-5,2.239-5,5
          C4.811,89.608,7.049,91.846,9.811,91.846z M9.811,83.721c1.723,0,3.125,1.402,3.125,3.125s-1.402,3.125-3.125,3.125
          s-3.125-1.402-3.125-3.125C6.686,85.123,8.088,83.721,9.811,83.721z"/>
        </svg>
      </a>
    {/if}
  </div>
</div>
