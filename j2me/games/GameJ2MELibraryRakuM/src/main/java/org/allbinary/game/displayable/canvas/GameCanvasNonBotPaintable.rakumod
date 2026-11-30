# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_GameCanvasNonBotPaintable;

class org::allbinary::game::displayable::canvas::GameCanvasNonBotPaintable is org::allbinary::graphics::paint::Paintable {
    has $.jf_gameCanvas is rw = Any;

    submethod TWEAK() { $jci_GameCanvasNonBotPaintable or org::allbinary::game::displayable::canvas::GameCanvasNonBotPaintable.jclinit; }

    method jclinit() {
        return if $jci_GameCanvasNonBotPaintable;
        $jci_GameCanvasNonBotPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_GameCanvasNonBotPaintable() {
        self;
    }
    method jinit_GameCanvasNonBotPaintable_1($gameCanvas is copy) {
        self.jinit_Paintable_0();
        self.initFields_GameCanvasNonBotPaintable();
        $!jf_gameCanvas = $gameCanvas;
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_gameCanvas.nonBotPaint_1($graphics);
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameCanvasNonBotPaintable', org::allbinary::game::displayable::canvas::GameCanvasNonBotPaintable);

