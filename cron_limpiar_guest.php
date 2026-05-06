<?php
if( !isset($_REQUEST['token']) )
    die();
require_once('config/config.inc.php');
require_once('init.php');

$umbral_dias = 7;
$db = Db::getInstance();
$sql_id_guest_limite = "SELECT g.id_guest FROM "._DB_PREFIX_."guest g LEFT JOIN "._DB_PREFIX_."customer c ON c.id_customer = g.id_customer WHERE c.date_add <= '".date('Y-m-d', strtotime('-'.$umbral_dias.' days'))." 23:59:59' ORDER BY g.id_guest DESC";
dump($sql_id_guest_limite);
$id_guest_limite = $db->getValue($sql_id_guest_limite);
if( !empty($id_guest_limite) )
{
    dump('ID guest limite: '.$id_guest_limite);
    $sql_eliminar_guest = "FROM "._DB_PREFIX_."guest WHERE id_customer = 0 AND id_guest < ".(int)$id_guest_limite;
    $select_eliminar_guest = "SELECT * ".$sql_eliminar_guest;
    dump($select_eliminar_guest);
    //dump($db->executeS($select_eliminar_guest));
    $db->query("DELETE ".$sql_eliminar_guest);
}
