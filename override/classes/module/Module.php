<?php
class Module extends ModuleCore
{
    protected function installNewTablesAndFields()
    {
        //Creamos tablas nuevas
        if( isset($this->newTables) && !empty($this->newTables) )
        {
            foreach( $this->newTables as $nt )
            {
                $createTable = 'CREATE TABLE IF NOT EXISTS `' . _DB_PREFIX_ . $nt['table'].'` (';
                $tableFields = '';
                $primaryKey = array();

                foreach( $nt['fields'] as $ntfName=>$ntfValue )
                {
                    if( !empty($tableFields) )
                        $tableFields .= ', ';

                    $tableFields .= '`'.$ntfName.'` '.$ntfValue['type'];

                    if( isset($ntfValue['primary_key']) )
                        $primaryKey[] = $ntfName;

                    if( isset($ntfValue['auto_increment']) )
                        $tableFields .= ' AUTO_INCREMENT';

                    if( isset($ntfValue['default']) )
                        $tableFields .= ' DEFAULT '.$ntfValue['default'];                       
                }

                $createTable .= $tableFields.', PRIMARY KEY (`'.implode('`,`', $primaryKey).'`))';

                Db::getInstance()->query($createTable);
            }
        }

        //Creamos campos nuevos
        if( isset($this->newFields) && !empty($this->newFields) )
        {
            foreach( $this->newFields as $nf )
            {
                //Comprobamos si la columna ya existe
                $checkField = Db::getInstance()->getRow('SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = "'._DB_NAME_.'" AND TABLE_NAME = "'._DB_PREFIX_.$nf['table'].'" AND COLUMN_NAME = "'.$nf['field'].'";');
                if( empty($checkField) )
                    Db::getInstance()->query('ALTER TABLE `'._DB_PREFIX_.$nf['table'].'` ADD `'.$nf['field'].'` '.$nf['field_type'].';');
            }
        }

        return true;
    }

    protected function installNewTab($publicName, $className)
    {
        $parent_tab = Tab::getInstanceFromClassName('AdminSPH');
        if( empty($parent_tab->id) )
        {
            $parent_tab = new Tab();
            $parent_tab->name = array($this->context->language->id => $this->l('SweetPapayaHome'));
            $parent_tab->class_name = 'AdminSPH';
            $parent_tab->id_parent = 0;
            $parent_tab->module = $this->name;
            $parent_tab->add();
        }

        $tab = new Tab;
        $tab->name = array($this->context->language->id => $publicName);
        $tab->class_name = 'Admin'.$className;
        $tab->id_parent = $parent_tab->id;
        $tab->module = $this->name;
        $tab->icon = 'sph';
        $tab->add();

        return true;
    }
}