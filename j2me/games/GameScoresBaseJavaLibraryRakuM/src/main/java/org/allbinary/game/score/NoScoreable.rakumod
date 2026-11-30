# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::Scoreable;
my $jci_NoScoreable;
my $jsf_NoScoreable__SINGLETON = Any;

class org::allbinary::game::score::NoScoreable is org::allbinary::game::score::Scoreable {

    submethod TWEAK() { $jci_NoScoreable or org::allbinary::game::score::NoScoreable.jclinit; }

    method jclinit() {
        return if $jci_NoScoreable;
        $jci_NoScoreable = True;
        org::allbinary::game::score::Scoreable.jclinit;
        $jsf_NoScoreable__SINGLETON = JR.c('org::allbinary::game::score::NoScoreable').new.jinit_NoScoreable_0();
    }
    method jsget_SINGLETON() is rw { $jci_NoScoreable or org::allbinary::game::score::NoScoreable.jclinit; $jsf_NoScoreable__SINGLETON }

    method initFields_NoScoreable() {
        self;
    }
    method getInstance_0() {
        $jci_NoScoreable or org::allbinary::game::score::NoScoreable.jclinit;
        return $jsf_NoScoreable__SINGLETON;
    }
    method jinit_NoScoreable_0() {
        self.jinit_Scoreable_1(0);
        self.initFields_NoScoreable();
        self;
    }
    method addPoints_1($points is copy) {
    }
    method removePoints_1($points is copy) {
    }
}


JR.register('org::allbinary::game::score::NoScoreable', org::allbinary::game::score::NoScoreable);

