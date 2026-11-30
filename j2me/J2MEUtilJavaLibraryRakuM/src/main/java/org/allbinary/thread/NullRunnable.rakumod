# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::ARunnable;
my $jci_NullRunnable;
my $jsf_NullRunnable__instance = Any;

class org::allbinary::thread::NullRunnable is org::allbinary::thread::ARunnable {

    submethod TWEAK() { $jci_NullRunnable or org::allbinary::thread::NullRunnable.jclinit; }

    method jclinit() {
        return if $jci_NullRunnable;
        $jci_NullRunnable = True;
        org::allbinary::thread::ARunnable.jclinit;
        $jsf_NullRunnable__instance = JR.c('org::allbinary::thread::NullRunnable').new.jinit_NullRunnable_0();
    }
    method jsget_instance() is rw { $jci_NullRunnable or org::allbinary::thread::NullRunnable.jclinit; $jsf_NullRunnable__instance }

    method initFields_NullRunnable() {
        self;
    }
    method getInstance_0() {
        $jci_NullRunnable or org::allbinary::thread::NullRunnable.jclinit;
        return $jsf_NullRunnable__instance;
    }
    method jinit_NullRunnable_0() {
        self.jinit_ARunnable_0();
        self.initFields_NullRunnable();
        self;
    }
}


JR.register('org::allbinary::thread::NullRunnable', org::allbinary::thread::NullRunnable);

