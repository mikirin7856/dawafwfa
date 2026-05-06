<div class="simpleblog__featuredProducts">
    <h3 class="h2">{l s='Related products' d='Modules.Phsimpleblog.Shop'}</h3>
    <div class="products pk-carousel relative" data-desktopnum="4" data-tabletnum="3" data-phonenum="2" data-loop="0" data-autoplay="0" data-navwrap="0">
    {foreach from=$related_products item="product"}
    {block name='product_miniature'}
      {include file='catalog/_partials/miniatures/product.tpl' product=$product}
    {/block}
    {/foreach}
    </div>
</div>