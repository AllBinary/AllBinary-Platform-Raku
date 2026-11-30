# Generated Code Do Not Modify
# package org.allbinary.business.category.store.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::CategoryInterface;
need org::allbinary::data::tables::TableMappingInterface;
need org::allbinary::logic::control::validate::ValidationInterface;
need org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface;
my $jci_StoreThemeCategoryInterface;

role org::allbinary::business::category::store::theme::StoreThemeCategoryInterface does org::allbinary::business::category::CategoryInterface does org::allbinary::data::tables::TableMappingInterface does org::allbinary::logic::control::validate::ValidationInterface does org::allbinary::logic::visual::transform::info::CompositeTransformInfoInterface {
}

class org::allbinary::business::category::store::theme::StoreThemeCategoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_StoreThemeCategoryInterface;
        $jci_StoreThemeCategoryInterface = True;
    }
    
    
}


JR.register('org::allbinary::business::category::store::theme::StoreThemeCategoryInterface', org::allbinary::business::category::store::theme::StoreThemeCategoryInterface);
JR.register('org::allbinary::business::category::store::theme::StoreThemeCategoryInterface_jstatics', org::allbinary::business::category::store::theme::StoreThemeCategoryInterface_jstatics);
#jdeclare: addTheme_1 getThemes_0

