# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::Canvas;
my $jci_GameFeatureCanvas;

class org::allbinary::game::configuration::feature::GameFeatureCanvas is javax::microedition::lcdui::Canvas {

    submethod TWEAK() { $jci_GameFeatureCanvas or org::allbinary::game::configuration::feature::GameFeatureCanvas.jclinit; }

    method jclinit() {
        return if $jci_GameFeatureCanvas;
        $jci_GameFeatureCanvas = True;
        javax::microedition::lcdui::Canvas.jclinit;
    }

    method initFields_GameFeatureCanvas() {
        self;
    }
    method jinit_GameFeatureCanvas_0() {
        self.jinit_Canvas_0();
        self.initFields_GameFeatureCanvas();
        self;
    }
    method paint_1($graphics is copy) {
    }
}


JR.register('org::allbinary::game::configuration::feature::GameFeatureCanvas', org::allbinary::game::configuration::feature::GameFeatureCanvas);

