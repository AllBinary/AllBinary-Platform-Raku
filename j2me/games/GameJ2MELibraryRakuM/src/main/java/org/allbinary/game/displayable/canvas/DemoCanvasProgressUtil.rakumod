# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_DemoCanvasProgressUtil;

class org::allbinary::game::displayable::canvas::DemoCanvasProgressUtil is java::lang::Object {

    submethod TWEAK() { $jci_DemoCanvasProgressUtil or org::allbinary::game::displayable::canvas::DemoCanvasProgressUtil.jclinit; }

    method jclinit() {
        return if $jci_DemoCanvasProgressUtil;
        $jci_DemoCanvasProgressUtil = True;
    }

    method initFields_DemoCanvasProgressUtil() {
        self;
    }

    method jinit_DemoCanvasProgressUtil_0() {
        self.jinit_Object_0();
        self.initFields_DemoCanvasProgressUtil();
        self;
    }
    method showProgress_1($demoCanvas is copy) {
        $jci_DemoCanvasProgressUtil or org::allbinary::game::displayable::canvas::DemoCanvasProgressUtil.jclinit;
        JR.c('org::allbinary::game::displayable::canvas::DemoCanvasProgressUtil').showProgressOptionallyInTheBackground_2($demoCanvas, False);
    }
    method showProgressOptionallyInTheBackground_2($demoCanvas is copy, $background is copy) {
        $jci_DemoCanvasProgressUtil or org::allbinary::game::displayable::canvas::DemoCanvasProgressUtil.jclinit;
        my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
        $progressCanvas.startBackground_1($background);
        my $paintableArray = JR.newArray(2, Any);
        $paintableArray[0] = $progressCanvas;
        $paintableArray[1] = $demoCanvas.getDefaultPaintableInterface_0();
        $demoCanvas.setDefaultPaintableInterface_1(JR.c('org::allbinary::graphics::paint::PaintableComposite').new.jinit_PaintableComposite_1($paintableArray));
        $demoCanvas.setPaintableInterface_1($demoCanvas.getDefaultPaintableInterface_0());
    }
}


JR.register('org::allbinary::game::displayable::canvas::DemoCanvasProgressUtil', org::allbinary::game::displayable::canvas::DemoCanvasProgressUtil);

