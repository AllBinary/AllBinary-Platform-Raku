# Generated Code Do Not Modify
# package org.allbinary.data.tables.log
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_LogTableEntityInterface;

role org::allbinary::data::tables::log::LogTableEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::log::LogTableEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_LogTableEntityInterface;
        $jci_LogTableEntityInterface = True;
    }
    
    
}


JR.register('org::allbinary::data::tables::log::LogTableEntityInterface', org::allbinary::data::tables::log::LogTableEntityInterface);
JR.register('org::allbinary::data::tables::log::LogTableEntityInterface_jstatics', org::allbinary::data::tables::log::LogTableEntityInterface_jstatics);
#jdeclare: deleteWhere_2 insert_1

