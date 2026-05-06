<?php
if (!defined('_PS_VERSION_'))
    exit;

class HomeproductscatabOverride extends Homeproductscatab
{
    public function hookDisplayHome()
    {
        $categories = Homecatab::getActiveCategories($this->context->language->id);
        if (is_array($categories) && count($categories) > 0) {
            foreach ($categories as $key => $value) {
                $category = new Category($value['id_category'], $this->context->language->id);
                $products = $this->getProducts($value['id_category'], $value['items'], $value['orderby'], $value['orderway']);
                $categories[$key] = array(
                    'name' => $category->name,
                    'products' => $products,
                    'id_category' => $category->id,
                    'link_rewrite' => $category->link_rewrite
                );
            }
        }

        $this->context->smarty->assign(array(
            'categories' => $categories
        ));

        return $this->display(__FILE__, 'home.tpl');
    }
}
