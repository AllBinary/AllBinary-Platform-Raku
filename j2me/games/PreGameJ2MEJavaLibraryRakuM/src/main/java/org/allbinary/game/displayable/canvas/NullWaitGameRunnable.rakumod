# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameRunnable;
my $jci_NullWaitGameRunnable;
my $jsf_NullWaitGameRunnable__instance = Any;

class org::allbinary::game::displayable::canvas::NullWaitGameRunnable is org::allbinary::game::displayable::canvas::GameRunnable {

    submethod TWEAK() { $jci_NullWaitGameRunnable or org::allbinary::game::displayable::canvas::NullWaitGameRunnable.jclinit; }

    method jclinit() {
        return if $jci_NullWaitGameRunnable;
        $jci_NullWaitGameRunnable = True;
        org::allbinary::game::displayable::canvas::GameRunnable.jclinit;
        $jsf_NullWaitGameRunnable__instance = JR.c('org::allbinary::game::displayable::canvas::NullWaitGameRunnable').new.jinit_NullWaitGameRunnable_0();
    }
    method jsget_instance() is rw { $jci_NullWaitGameRunnable or org::allbinary::game::displayable::canvas::NullWaitGameRunnable.jclinit; $jsf_NullWaitGameRunnable__instance }

    method initFields_NullWaitGameRunnable() {
        self;
    }

    method jinit_NullWaitGameRunnable_0() {
        self.jinit_GameRunnable_0();
        self.initFields_NullWaitGameRunnable();
        self;
    }
    method getInstance_0() {
        $jci_NullWaitGameRunnable or org::allbinary::game::displayable::canvas::NullWaitGameRunnable.jclinit;
        return $jsf_NullWaitGameRunnable__instance;
    }
}


JR.register('org::allbinary::game::displayable::canvas::NullWaitGameRunnable', org::allbinary::game::displayable::canvas::NullWaitGameRunnable);

