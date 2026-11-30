# Generated Code Do Not Modify
# package org.allbinary.data.tables.context.module.storefronts
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_StoreFrontsEntityInterface;

role org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_StoreFrontsEntityInterface;
        $jci_StoreFrontsEntityInterface = True;
    }
    
    
    
    
    
}


JR.register('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityInterface', org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityInterface);
JR.register('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityInterface_jstatics', org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityInterface_jstatics);
#jdeclare: getStoreFrontInterface_1 getStoreFrontNames_0 delete_1 insert_1 update_1

