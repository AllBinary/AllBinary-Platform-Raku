# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::PriorityRunnable;
my $jci_NullPriorityRunnable;

class org::allbinary::thread::NullPriorityRunnable is java::lang::Object does org::allbinary::thread::PriorityRunnable {

    submethod TWEAK() { $jci_NullPriorityRunnable or org::allbinary::thread::NullPriorityRunnable.jclinit; }

    method jclinit() {
        return if $jci_NullPriorityRunnable;
        $jci_NullPriorityRunnable = True;
    }

    method initFields_NullPriorityRunnable() {
        self;
    }

    method jinit_NullPriorityRunnable_0() {
        self.jinit_Object_0();
        self.initFields_NullPriorityRunnable();
        self;
    }
    method getPriority_0() {
        return 0;
    }
    method isDone_0() {
        return True;
    }
    method reset_0() {
    }
    method run_0() {
    }
}


JR.register('org::allbinary::thread::NullPriorityRunnable', org::allbinary::thread::NullPriorityRunnable);

