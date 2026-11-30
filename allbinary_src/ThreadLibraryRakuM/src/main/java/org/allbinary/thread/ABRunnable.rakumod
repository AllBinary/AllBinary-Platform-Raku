# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::thread::RunnableInterface;
my $jci_ABRunnable;

class org::allbinary::thread::ABRunnable is java::lang::Object does org::allbinary::thread::RunnableInterface {
    has $.jf_running is rw = False;

    submethod TWEAK() { $jci_ABRunnable or org::allbinary::thread::ABRunnable.jclinit; }

    method jclinit() {
        return if $jci_ABRunnable;
        $jci_ABRunnable = True;
    }

    method initFields_ABRunnable() {
        $!jf_running = False;
        self;
    }

    method jinit_ABRunnable_0() {
        self.jinit_Object_0();
        self.initFields_ABRunnable();
        self;
    }
    method setThread_1($thread is copy) {
    }
    method isRunning_0() {
        return $!jf_running;
    }
    method setRunning_1($running is copy) {
        $!jf_running = $running;
    }
    method run_0() {
    }
    method getType_0() {
        return JR.i32(-1);
    }
}


JR.register('org::allbinary::thread::ABRunnable', org::allbinary::thread::ABRunnable);

