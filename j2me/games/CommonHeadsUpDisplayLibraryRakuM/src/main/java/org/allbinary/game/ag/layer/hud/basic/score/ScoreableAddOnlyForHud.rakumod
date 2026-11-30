# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::Scoreable;
my $jci_ScoreableAddOnlyForHud;

class org::allbinary::game::ag::layer::hud::basic::score::ScoreableAddOnlyForHud is org::allbinary::game::score::Scoreable {
    has $.jf_scoreHudWidget is rw = Any;

    submethod TWEAK() { $jci_ScoreableAddOnlyForHud or org::allbinary::game::ag::layer::hud::basic::score::ScoreableAddOnlyForHud.jclinit; }

    method jclinit() {
        return if $jci_ScoreableAddOnlyForHud;
        $jci_ScoreableAddOnlyForHud = True;
        org::allbinary::game::score::Scoreable.jclinit;
    }

    method initFields_ScoreableAddOnlyForHud() {
        self;
    }
    method jinit_ScoreableAddOnlyForHud_1($scoreVectorGraphic is copy) {
        self.jinit_Scoreable_1(0);
        self.initFields_ScoreableAddOnlyForHud();
        $!jf_scoreHudWidget = $scoreVectorGraphic;
        self.getScoreHudWidget_0().set_1(0);
        self;
    }
    method removePoints_1($points is copy) {
    }
    method addPoints_1($points is copy) {
        self.org::allbinary::game::score::Scoreable::addPoints_1($points);
        self.getScoreHudWidget_0().add_1($points);
    }
    method getScoreHudWidget_0() {
        return $!jf_scoreHudWidget;
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::score::ScoreableAddOnlyForHud', org::allbinary::game::ag::layer::hud::basic::score::ScoreableAddOnlyForHud);

