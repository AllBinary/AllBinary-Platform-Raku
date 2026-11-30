# Generated Code Do Not Modify
# package org.allbinary.data.tree.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::category::CategoryModifierTreeInterface;
my $jci_CategoryLoaderInterface;

role org::allbinary::data::tree::category::CategoryLoaderInterface does org::allbinary::data::tree::category::CategoryModifierTreeInterface {
}

class org::allbinary::data::tree::category::CategoryLoaderInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CategoryLoaderInterface;
        $jci_CategoryLoaderInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::data::tree::category::CategoryLoaderInterface', org::allbinary::data::tree::category::CategoryLoaderInterface);
JR.register('org::allbinary::data::tree::category::CategoryLoaderInterface_jstatics', org::allbinary::data::tree::category::CategoryLoaderInterface_jstatics);
#jdeclare: getDoc_1 get_1 getAll_1

