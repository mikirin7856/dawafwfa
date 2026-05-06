{**

* Card payment REDSYS virtual POS

*

* NOTICE OF LICENSE

*

* This product is licensed for one customer to use on one installation (test stores and multishop included).

* Site developer has the right to modify this module to suit their needs, but can not redistribute the module in

* whole or in part. Any other use of this module constitues a violation of the user agreement.

*

* DISCLAIMER

*

* NO WARRANTIES OF DATA SAFETY OR MODULE SECURITY

* ARE EXPRESSED OR IMPLIED. USE THIS MODULE IN ACCORDANCE

* WITH YOUR MERCHANT AGREEMENT, KNOWING THAT VIOLATIONS OF

* PCI COMPLIANCY OR A DATA BREACH CAN COST THOUSANDS OF DOLLARS

* IN FINES AND DAMAGE A STORES REPUTATION. USE AT YOUR OWN RISK.

*

*  @author    idnovate

*  @copyright 2020 idnovate

*  @license   See above

*}



{extends file='page.tpl'}

{block name='hook_after_body_opening_tag'}

 <script type="text/javascript">

     if (window.self !== window.top) {

         document.body.style.display = 'none';

         window.parent.location = window.location.href;

     }

 </script>

{/block}



{block name='page_content'}

	{if $advanced_summary}

		<div class="redsys_ko">

			<h1>{l s='The payment could not be completed correctly' mod='redsys'}{if isset($error)}. {l s='Cause' mod='redsys'}: <span style='color:#F36769'>{$error}</span>{/if}</h1>

		</div>



		<div class="card">

			<div class="card-block">

				<h3 class="card-title h3">{l s='REDSYS Transaction details' mod='redsys'}</h3>

				<hr />

				{if $response_code}

					<p><b>{l s='Response code' mod='redsys'}:</b> {$response_code}</p>

				{/if}

				{if $datetime}

					<p><b>{l s='Transaction datetime' mod='redsys'}:</b> {$datetime}</p>

				{/if}

				{if $fuc}

					<p><b>{l s='FUC number' mod='redsys'}:</b> {$fuc}</p>

				{/if}

				{if $tpv_name}

					<p><b>{l s='Commerce name' mod='redsys'}:</b> {$tpv_name}</p>

				{/if}

				{if $url}

					<p><b>{l s='Store URL' mod='redsys'}:</b> {$url}</p>

				{/if}

			</div>

		</div>

	{else}

		<div class="redsys_ko">

			<h1>{l s='The payment could not be completed correctly' mod='redsys'}{if isset($error)}. {l s='Cause' mod='redsys'}: <span style='color:#F36769'>{$error}</span>{/if}</h1>

		</div>

	{/if}

{/block}





