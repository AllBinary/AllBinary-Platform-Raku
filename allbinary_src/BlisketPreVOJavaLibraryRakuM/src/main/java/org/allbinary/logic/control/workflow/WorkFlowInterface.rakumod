# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
use v6.d;
need JR;
need java::lang::Object;
my $jci_WorkFlowInterface;

role org::allbinary::logic::control::workflow::WorkFlowInterface {
}

class org::allbinary::logic::control::workflow::WorkFlowInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_WorkFlowInterface;
        $jci_WorkFlowInterface = True;
    }
    
    
}


JR.register('org::allbinary::logic::control::workflow::WorkFlowInterface', org::allbinary::logic::control::workflow::WorkFlowInterface);
JR.register('org::allbinary::logic::control::workflow::WorkFlowInterface_jstatics', org::allbinary::logic::control::workflow::WorkFlowInterface_jstatics);
#jdeclare: getName_0 process_0

