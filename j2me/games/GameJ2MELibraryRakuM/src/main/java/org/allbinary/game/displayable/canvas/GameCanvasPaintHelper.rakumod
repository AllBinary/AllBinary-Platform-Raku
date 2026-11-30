# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::ProcessPaintable;
my $jci_GameCanvasPaintHelper;

class org::allbinary::game::displayable::canvas::GameCanvasPaintHelper is org::allbinary::graphics::paint::ProcessPaintable {
    has $.jf_gameCanvas is rw = Any;

    submethod TWEAK() { $jci_GameCanvasPaintHelper or org::allbinary::game::displayable::canvas::GameCanvasPaintHelper.jclinit; }

    method jclinit() {
        return if $jci_GameCanvasPaintHelper;
        $jci_GameCanvasPaintHelper = True;
        org::allbinary::graphics::paint::ProcessPaintable.jclinit;
    }

    method initFields_GameCanvasPaintHelper() {
        self;
    }
    method jinit_GameCanvasPaintHelper_1($gameCanvas is copy) {
        self.jinit_ProcessPaintable_0();
        self.initFields_GameCanvasPaintHelper();
        $!jf_gameCanvas = $gameCanvas;
        self;
    }
    method process_0() {
    }
    method paint_1($graphics is copy) {
        $!jf_gameCanvas.draw_1($graphics);
    }
}


JR.register('org::allbinary::game::displayable::canvas::GameCanvasPaintHelper', org::allbinary::game::displayable::canvas::GameCanvasPaintHelper);

