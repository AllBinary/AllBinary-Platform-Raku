# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.queue
use v6.d;
need JR;
need java::lang::Object;
my $jci_EmailQueueInterface;

role org::allbinary::logic::communication::smtp::queue::EmailQueueInterface {
}

class org::allbinary::logic::communication::smtp::queue::EmailQueueInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_EmailQueueInterface;
        $jci_EmailQueueInterface = True;
    }
    
    
}


JR.register('org::allbinary::logic::communication::smtp::queue::EmailQueueInterface', org::allbinary::logic::communication::smtp::queue::EmailQueueInterface);
JR.register('org::allbinary::logic::communication::smtp::queue::EmailQueueInterface_jstatics', org::allbinary::logic::communication::smtp::queue::EmailQueueInterface_jstatics);
#jdeclare: offer_1 remove_0

