# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::ScoreableInterface;
my $jci_Scoreable;
my $jsf_Scoreable__ID = Any;

class org::allbinary::game::score::Scoreable is java::lang::Object does org::allbinary::game::score::ScoreableInterface {
    has $.jf_points is rw = 0;

    submethod TWEAK() { $jci_Scoreable or org::allbinary::game::score::Scoreable.jclinit; }

    method jclinit() {
        return if $jci_Scoreable;
        $jci_Scoreable = True;
        $jsf_Scoreable__ID = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(3);
    }
    method jsget_ID() is rw { $jci_Scoreable or org::allbinary::game::score::Scoreable.jclinit; $jsf_Scoreable__ID }

    method initFields_Scoreable() {
        self;
    }
    method jinit_Scoreable_1($points is copy) {
        self.jinit_Object_0();
        self.initFields_Scoreable();
        $!jf_points = $points;
        self;
    }
    method addPoints_1($points is copy) {
        $!jf_points = JR.i32($!jf_points + $points);
    }
    method removePoints_1($points is copy) {
        $!jf_points = JR.i32($!jf_points - $points);
    }
    method setPoints_1($points is copy) {
        $!jf_points = $points;
    }
    method getPoints_0() {
        return $!jf_points;
    }
}


JR.register('org::allbinary::game::score::Scoreable', org::allbinary::game::score::Scoreable);

