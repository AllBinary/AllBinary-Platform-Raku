# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_GameRunnable;

class org::allbinary::game::displayable::canvas::GameRunnable is java::lang::Object does java::lang::Runnable {
    has $.jf_WAIT is rw = 0;
    has $.jf_FAST is rw = 0;
    has $.jf_waitInMillis is rw = 0;

    submethod TWEAK() { $jci_GameRunnable or org::allbinary::game::displayable::canvas::GameRunnable.jclinit; }

    method jclinit() {
        return if $jci_GameRunnable;
        $jci_GameRunnable = True;
    }

    method initFields_GameRunnable() {
        $!jf_WAIT = 240;
        $!jf_FAST = 60;
        $!jf_waitInMillis = $!jf_WAIT;
        self;
    }
    method jinit_GameRunnable_0() {
        self.jinit_Object_0();
        self.initFields_GameRunnable();
        self;
    }
    method run_0() {
        JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().process_0();
    }
    method processLoopSleep_0() {
        JR.c('java::lang::Thread').sleep_1($!jf_waitInMillis);
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameRunnable', org::allbinary::game::displayable::canvas::GameRunnable);

