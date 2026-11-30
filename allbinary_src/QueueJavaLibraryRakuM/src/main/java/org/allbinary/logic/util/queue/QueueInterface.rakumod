# Generated Code Do Not Modify
# package org.allbinary.logic.util.queue
use v6.d;
need JR;
need java::lang::Object;
my $jci_QueueInterface;

role org::allbinary::logic::util::queue::QueueInterface {
}

class org::allbinary::logic::util::queue::QueueInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_QueueInterface;
        $jci_QueueInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::logic::util::queue::QueueInterface', org::allbinary::logic::util::queue::QueueInterface);
JR.register('org::allbinary::logic::util::queue::QueueInterface_jstatics', org::allbinary::logic::util::queue::QueueInterface_jstatics);
#jdeclare: offer_1 remove_1 remove_0

