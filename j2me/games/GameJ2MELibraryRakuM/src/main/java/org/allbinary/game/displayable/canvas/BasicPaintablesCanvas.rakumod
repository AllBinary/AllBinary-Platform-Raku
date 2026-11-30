# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::displayable::canvas::GameCommandCanvas;
my $jci_BasicPaintablesCanvas;

class org::allbinary::game::displayable::canvas::BasicPaintablesCanvas is org::allbinary::game::displayable::canvas::GameCommandCanvas {
    has $.jf_paintableArray is rw = Any;
    has $.jf_colorFillPaintable is rw = Any;

    submethod TWEAK() { $jci_BasicPaintablesCanvas or org::allbinary::game::displayable::canvas::BasicPaintablesCanvas.jclinit; }

    method jclinit() {
        return if $jci_BasicPaintablesCanvas;
        $jci_BasicPaintablesCanvas = True;
        org::allbinary::game::displayable::canvas::GameCommandCanvas.jclinit;
    }

    method initFields_BasicPaintablesCanvas() {
        self;
    }
    method jinit_BasicPaintablesCanvas_4($cmdListener is copy, $name is copy, $allBinaryGameLayerManager is copy, $paintableArray is copy) {
        self.jinit_GameCommandCanvas_4($cmdListener, $name, $allBinaryGameLayerManager.getBackgroundBasicColor_0(), $allBinaryGameLayerManager.getForegroundBasicColor_0());
        self.initFields_BasicPaintablesCanvas();
        $!jf_paintableArray = $paintableArray;
        $!jf_colorFillPaintable = JR.c('org::allbinary::game::paint::ColorFillPaintableFactory').getInstance_0().getInstance_2($allBinaryGameLayerManager.getBackgroundBasicColor_0(), False);
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_colorFillPaintable.paint_1($graphics);
        $graphics.setColor_1(self.jf_foregroundColor);
        {
            my $index = JR.i32($!jf_paintableArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $!jf_paintableArray[$index].paint_1($graphics);
        }
        }
        self.org::allbinary::game::displayable::canvas::GameCommandCanvas::paint_1($graphics);
    }
}


JR.register('org::allbinary::game::displayable::canvas::BasicPaintablesCanvas', org::allbinary::game::displayable::canvas::BasicPaintablesCanvas);

