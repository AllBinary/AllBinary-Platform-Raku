# Generated Code Do Not Modify
# package org.allbinary.logic.util.queue
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicQueue;

class org::allbinary::logic::util::queue::BasicQueue is java::lang::Object {
    has $.jf_queueVector is rw = Any;

    submethod TWEAK() { $jci_BasicQueue or org::allbinary::logic::util::queue::BasicQueue.jclinit; }

    method jclinit() {
        return if $jci_BasicQueue;
        $jci_BasicQueue = True;
    }

    method initFields_BasicQueue() {
        $!jf_queueVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_BasicQueue_0() {
        self.jinit_Object_0();
        self.initFields_BasicQueue();
        self;
    }
    method offer_1($anyType is copy) {
        $!jf_queueVector.add_1($anyType);
        return True;
    }
    method remove_1($anyType is copy) {
        $!jf_queueVector.remove_1($anyType);
    }
    method removeLast_0() {
        my $anyType = $!jf_queueVector.get_1(JR.i32($!jf_queueVector.size_0() - 1));
        $!jf_queueVector.remove_1($anyType);
        return $anyType;
    }
}


JR.register('org::allbinary::logic::util::queue::BasicQueue', org::allbinary::logic::util::queue::BasicQueue);

