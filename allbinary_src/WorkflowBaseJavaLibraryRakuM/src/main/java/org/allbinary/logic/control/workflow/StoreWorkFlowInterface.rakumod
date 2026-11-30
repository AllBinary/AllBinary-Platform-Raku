# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::control::workflow::WorkFlowInterface;
my $jci_StoreWorkFlowInterface;

role org::allbinary::logic::control::workflow::StoreWorkFlowInterface does org::allbinary::logic::control::workflow::WorkFlowInterface {
}

class org::allbinary::logic::control::workflow::StoreWorkFlowInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_StoreWorkFlowInterface;
        $jci_StoreWorkFlowInterface = True;
    }
    
}


JR.register('org::allbinary::logic::control::workflow::StoreWorkFlowInterface', org::allbinary::logic::control::workflow::StoreWorkFlowInterface);
JR.register('org::allbinary::logic::control::workflow::StoreWorkFlowInterface_jstatics', org::allbinary::logic::control::workflow::StoreWorkFlowInterface_jstatics);
#jdeclare: getStoreName_0

