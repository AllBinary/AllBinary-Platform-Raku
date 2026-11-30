# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_ARunnable;

class org::allbinary::thread::ARunnable is java::lang::Object does java::lang::Runnable {

    submethod TWEAK() { $jci_ARunnable or org::allbinary::thread::ARunnable.jclinit; }

    method jclinit() {
        return if $jci_ARunnable;
        $jci_ARunnable = True;
    }

    method initFields_ARunnable() {
        self;
    }

    method jinit_ARunnable_0() {
        self.jinit_Object_0();
        self.initFields_ARunnable();
        self;
    }
    method run_0() {
    }
}


JR.register('org::allbinary::thread::ARunnable', org::allbinary::thread::ARunnable);

