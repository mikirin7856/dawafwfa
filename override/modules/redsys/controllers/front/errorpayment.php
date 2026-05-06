<?php

/**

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

*/



class RedsysErrorPaymentModuleFrontControllerOverride extends RedsysErrorPaymentModuleFrontController

{

    public function initContent()

    {

        $this->display_column_left = false;

        $this->display_column_right = false;



        parent::initContent();



        $error = '';

        $datetime = '';

        $fuc = '';

        $response_code = '';

        $tpv_name = '';

        $url = '';

        $advanced_summary = false;



        if (Tools::getValue('Ds_MerchantParameters')) {

            $merchantParameters = Tools::getValue('Ds_MerchantParameters');

            $signatureVersion = Tools::getValue('Ds_SignatureVersion');

            $signature = Tools::getValue('Ds_Signature');

            $signObject = new RedsysAPI();

            $decodec = $signObject->decodeMerchantParameters($merchantParameters);

            $decodec_array = json_decode($decodec, true);

            if (isset($decodec_array['Ds_Response'])) {

                $redsys = new Redsys();

                $error = $redsys->getResponseDescriptionText(strval(ltrim($decodec_array['Ds_Response'])));

                

                // Obtener información de la transacción desde los parámetros

                if (isset($decodec_array['Ds_Date']) && isset($decodec_array['Ds_Hour'])) {

                    $date = urldecode($decodec_array['Ds_Date']);

                    $hour = urldecode($decodec_array['Ds_Hour']);

                    // Formatear fecha y hora correctamente

                    $datetime = $date . ' ' . $hour;

                }

                

                if (isset($decodec_array['Ds_MerchantCode'])) {

                    $fuc = $decodec_array['Ds_MerchantCode'];

                }

                

                if (isset($decodec_array['Ds_AuthorisationCode'])) {

                    $response_code = strval(ltrim($decodec_array['Ds_Response'])).' - '.$error;

                }

                

                // Obtener información del TPV desde el Ds_MerchantData

                if (isset($decodec_array['Ds_MerchantData'])) {

                    $merchant_data = $decodec_array['Ds_MerchantData'];

                    $merchant_data_array = explode(';', str_replace('+', ' ', $merchant_data));

                    if (count($merchant_data_array) < 3) {

                        $merchant_data_array = explode('%3B', str_replace('+', ' ', $merchant_data));

                    }

                    

                    if (is_array($merchant_data_array) && count($merchant_data_array) > 1) {

                        $tpv = new RedsysTPV($merchant_data_array[1]);

                        if (Validate::isLoadedObject($tpv)) {

                            $tpv_name = $tpv->name;

                            $advanced_summary = (bool)$tpv->advanced_summary;

                        }

                    }

                }

                

                // Obtener URL de la tienda

                $protocol = (isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] === 'on') ? 'https' : 'http';

                $url = $protocol . '://' . $_SERVER["HTTP_HOST"];

            }

        }



        $this->context->smarty->assign(array(

            'error' => $error,

            'datetime' => $datetime,

            'fuc' => $fuc,

            'response_code' => $response_code,

            'tpv_name' => $tpv_name,

            'url' => $url,

            'advanced_summary' => $advanced_summary,

        ));



        if (version_compare(_PS_VERSION_, '1.7', '>=')) {

            $this->setTemplate('module:redsys/views/templates/front/pago_error_17.tpl');

        } else {

            $this->setTemplate('pago_error.tpl');

        }

    }

}

