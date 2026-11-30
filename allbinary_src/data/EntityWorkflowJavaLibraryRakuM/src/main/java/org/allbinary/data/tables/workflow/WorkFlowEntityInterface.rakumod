# Generated Code Do Not Modify
# package org.allbinary.data.tables.workflow
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_WorkFlowEntityInterface;

role org::allbinary::data::tables::workflow::WorkFlowEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::workflow::WorkFlowEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_WorkFlowEntityInterface;
        $jci_WorkFlowEntityInterface = True;
    }
    
    
    
    
    
}


JR.register('org::allbinary::data::tables::workflow::WorkFlowEntityInterface', org::allbinary::data::tables::workflow::WorkFlowEntityInterface);
JR.register('org::allbinary::data::tables::workflow::WorkFlowEntityInterface_jstatics', org::allbinary::data::tables::workflow::WorkFlowEntityInterface_jstatics);
#jdeclare: get_1 get_2 delete_2 insert_1 update_1

