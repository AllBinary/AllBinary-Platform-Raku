# Generated Code Do Not Modify
# package org.allbinary.data.tables
use v6.d;
need JR;
need java::lang::Object;
my $jci_TableMappingInterface;

role org::allbinary::data::tables::TableMappingInterface {
}

class org::allbinary::data::tables::TableMappingInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TableMappingInterface;
        $jci_TableMappingInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::data::tables::TableMappingInterface', org::allbinary::data::tables::TableMappingInterface);
JR.register('org::allbinary::data::tables::TableMappingInterface_jstatics', org::allbinary::data::tables::TableMappingInterface_jstatics);
#jdeclare: getKey_0 toVector_0 toHashMap_0

