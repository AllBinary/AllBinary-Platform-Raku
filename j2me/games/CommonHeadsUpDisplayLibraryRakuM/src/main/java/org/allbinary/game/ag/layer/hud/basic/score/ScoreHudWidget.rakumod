# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::layer::hud::basic::NumberStringHud;
my $jci_ScoreHudWidget;

class org::allbinary::game::ag::layer::hud::basic::score::ScoreHudWidget is org::allbinary::game::ag::layer::hud::basic::NumberStringHud {

    submethod TWEAK() { $jci_ScoreHudWidget or org::allbinary::game::ag::layer::hud::basic::score::ScoreHudWidget.jclinit; }

    method jclinit() {
        return if $jci_ScoreHudWidget;
        $jci_ScoreHudWidget = True;
        org::allbinary::game::ag::layer::hud::basic::NumberStringHud.jclinit;
    }

    method initFields_ScoreHudWidget() {
        self;
    }
    method getInstance_3($maxscore is copy, $location is copy, $direction is copy) {
        $jci_ScoreHudWidget or org::allbinary::game::ag::layer::hud::basic::score::ScoreHudWidget.jclinit;
        return JR.c('org::allbinary::game::ag::layer::hud::basic::score::ScoreHudWidget').new.jinit_ScoreHudWidget_5($maxscore, $location, $direction, 2, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_GREY);
    }
    method jinit_ScoreHudWidget_5($maxscore is copy, $location is copy, $direction is copy, $bufferZone is copy, $basicColor is copy) {
        self.jinit_NumberStringHud_6('Pts ', $maxscore, $location, $direction, $bufferZone, $basicColor);
        self.initFields_ScoreHudWidget();
        self.jf_updateMaxHeight = 14;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        self.jf_updateMaxWidth = JR.i32($font.getSize_0() * 5);
        self.org::allbinary::game::ag::layer::hud::basic::NumberStringHud::updateMeasurement_1($graphics);
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::score::ScoreHudWidget', org::allbinary::game::ag::layer::hud::basic::score::ScoreHudWidget);

