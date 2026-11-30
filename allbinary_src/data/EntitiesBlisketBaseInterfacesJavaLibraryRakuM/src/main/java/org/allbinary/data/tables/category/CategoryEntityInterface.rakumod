# Generated Code Do Not Modify
# package org.allbinary.data.tables.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_CategoryEntityInterface;

role org::allbinary::data::tables::category::CategoryEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::category::CategoryEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CategoryEntityInterface;
        $jci_CategoryEntityInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::data::tables::category::CategoryEntityInterface', org::allbinary::data::tables::category::CategoryEntityInterface);
JR.register('org::allbinary::data::tables::category::CategoryEntityInterface_jstatics', org::allbinary::data::tables::category::CategoryEntityInterface_jstatics);
#jdeclare: delete_1 insert_1 update_1

