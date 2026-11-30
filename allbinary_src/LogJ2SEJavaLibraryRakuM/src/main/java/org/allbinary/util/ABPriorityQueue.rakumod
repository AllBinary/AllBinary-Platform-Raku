# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need java::util::PriorityQueue;
my $jci_ABPriorityQueue;

class org::allbinary::util::ABPriorityQueue is java::util::PriorityQueue {

    submethod TWEAK() { $jci_ABPriorityQueue or org::allbinary::util::ABPriorityQueue.jclinit; }

    method jclinit() {
        return if $jci_ABPriorityQueue;
        $jci_ABPriorityQueue = True;
        java::util::PriorityQueue.jclinit;
    }

    method initFields_ABPriorityQueue() {
        self;
    }

    method jinit_ABPriorityQueue_0() {
        self.jinit_PriorityQueue_0();
        self.initFields_ABPriorityQueue();
        self;
    }
}


JR.register('org::allbinary::util::ABPriorityQueue', org::allbinary::util::ABPriorityQueue);

