# Generated Code Do Not Modify
# package org.allbinary.data.tables.generator
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_IdGeneratorEntityInterface;

role org::allbinary::data::tables::generator::IdGeneratorEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::generator::IdGeneratorEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_IdGeneratorEntityInterface;
        $jci_IdGeneratorEntityInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::data::tables::generator::IdGeneratorEntityInterface', org::allbinary::data::tables::generator::IdGeneratorEntityInterface);
JR.register('org::allbinary::data::tables::generator::IdGeneratorEntityInterface_jstatics', org::allbinary::data::tables::generator::IdGeneratorEntityInterface_jstatics);
#jdeclare: get_1 deleteWhere_2 insert_1 update_1

