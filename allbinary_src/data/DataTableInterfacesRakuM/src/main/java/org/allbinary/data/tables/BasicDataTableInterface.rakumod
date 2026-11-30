# Generated Code Do Not Modify
# package org.allbinary.data.tables
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicDataTableInterface;

role org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::BasicDataTableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BasicDataTableInterface;
        $jci_BasicDataTableInterface = True;
    }
    
    
}


JR.register('org::allbinary::data::tables::BasicDataTableInterface', org::allbinary::data::tables::BasicDataTableInterface);
JR.register('org::allbinary::data::tables::BasicDataTableInterface_jstatics', org::allbinary::data::tables::BasicDataTableInterface_jstatics);
#jdeclare: createTable_0 dropTable_0

