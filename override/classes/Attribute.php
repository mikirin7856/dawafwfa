<?php

class Attribute extends AttributeCore
{
    public $alto = 0;
    public $ancho = 0;

    public function __construct($id = null, $idLang = null, $idShop = null)
    {
        self::$definition['fields']['alto'] = ['type' => self::TYPE_FLOAT];
        self::$definition['fields']['ancho'] = ['type' => self::TYPE_FLOAT];
        parent::__construct($id, $idLang, $idShop);
    }
}
