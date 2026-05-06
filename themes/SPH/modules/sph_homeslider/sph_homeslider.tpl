{if $page.page_name == 'index'}
	{if $slides}
		<div id="carousel" class="carousel slide" data-ride="carousel">
			<div class="carousel-inner">
				{foreach from=$slides item=slide}
					<div class="carousel-item {if $slide@first}active{/if}">
						{if $slide.url != ''}
							<a href="{$slide.url}">
						{/if}
							<img class="first-slide hidden-md-down w-100" src="{$slide.image_url}" alt="{$slide.legend|escape}">
	            <img class="first-slide hidden-lg-up w-100" src="{$slide.image_small_url}" alt="{$slide.legend|escape}">
	          {if $slide.url != ''}
							</a>
						{/if}
					</div>
				{/foreach}
				<div class="direction" aria-label="{l s='Carousel buttons' d='Shop.Theme.Global'}">
	        <a class="left carousel-control" href="#carousel" role="button" data-slide="prev" aria-label="{l s='Previous' d='Shop.Theme.Global'}">
	          <span class="icon-prev hidden-xs" aria-hidden="true">
	            <i class="material-icons">&#xE5CB;</i>
	          </span>
	        </a>
	        <a class="right carousel-control" href="#carousel" role="button" data-slide="next" aria-label="{l s='Next' d='Shop.Theme.Global'}">
	          <span class="icon-next" aria-hidden="true">
	            <i class="material-icons">&#xE5CC;</i>
	          </span>
	        </a>
	      </div>
			</div>
		</div>
	{/if}
{/if}
