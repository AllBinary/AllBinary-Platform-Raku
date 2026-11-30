# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ABRunnable;
my $jci_NullABRunnable;
my $jsf_NullABRunnable__instance = Any;

class org::allbinary::thread::NullABRunnable is org::allbinary::thread::ABRunnable {

    submethod TWEAK() { $jci_NullABRunnable or org::allbinary::thread::NullABRunnable.jclinit; }

    method jclinit() {
        return if $jci_NullABRunnable;
        $jci_NullABRunnable = True;
        org::allbinary::thread::ABRunnable.jclinit;
        $jsf_NullABRunnable__instance = JR.c('org::allbinary::thread::NullABRunnable').new.jinit_NullABRunnable_0();
    }
    method jsget_instance() is rw { $jci_NullABRunnable or org::allbinary::thread::NullABRunnable.jclinit; $jsf_NullABRunnable__instance }

    method initFields_NullABRunnable() {
        self;
    }

    method jinit_NullABRunnable_0() {
        self.jinit_ABRunnable_0();
        self.initFields_NullABRunnable();
        self;
    }
    method getInstance_0() {
        $jci_NullABRunnable or org::allbinary::thread::NullABRunnable.jclinit;
        return $jsf_NullABRunnable__instance;
    }
    method isRunning_0() {
        return False;
    }
}


JR.register('org::allbinary::thread::NullABRunnable', org::allbinary::thread::NullABRunnable);

