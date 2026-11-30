# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.queue
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileEmailQueue;

class org::allbinary::logic::communication::smtp::queue::FileEmailQueue is java::lang::Object {
    has $.jf_domDocumentQueueInterface is rw = Any;

    submethod TWEAK() { $jci_FileEmailQueue or org::allbinary::logic::communication::smtp::queue::FileEmailQueue.jclinit; }

    method jclinit() {
        return if $jci_FileEmailQueue;
        $jci_FileEmailQueue = True;
    }

    method initFields_FileEmailQueue() {
        self;
    }
    method jinit_FileEmailQueue_0() {
        self.jinit_Object_0();
        self.initFields_FileEmailQueue();
        self;
    }
}


JR.register('org::allbinary::logic::communication::smtp::queue::FileEmailQueue', org::allbinary::logic::communication::smtp::queue::FileEmailQueue);

