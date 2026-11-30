# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_EndGamePaintable;

class org::allbinary::game::displayable::canvas::EndGamePaintable is org::allbinary::graphics::paint::Paintable {
    has $.jf_gameCanvas is rw = Any;

    submethod TWEAK() { $jci_EndGamePaintable or org::allbinary::game::displayable::canvas::EndGamePaintable.jclinit; }

    method jclinit() {
        return if $jci_EndGamePaintable;
        $jci_EndGamePaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_EndGamePaintable() {
        self;
    }
    method jinit_EndGamePaintable_1($gameCanvas is copy) {
        self.jinit_Paintable_0();
        self.initFields_EndGamePaintable();
        $!jf_gameCanvas = $gameCanvas;
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_gameCanvas.paintGameOver_1($graphics);
    }
}


JR.register('org::allbinary::game::displayable::canvas::EndGamePaintable', org::allbinary::game::displayable::canvas::EndGamePaintable);

