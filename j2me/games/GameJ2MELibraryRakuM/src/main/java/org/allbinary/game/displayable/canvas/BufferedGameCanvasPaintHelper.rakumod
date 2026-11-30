# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::ProcessPaintable;
my $jci_BufferedGameCanvasPaintHelper;
my $jsf_BufferedGameCanvasPaintHelper__MAX_IMAGES = 4;

class org::allbinary::game::displayable::canvas::BufferedGameCanvasPaintHelper is org::allbinary::graphics::paint::ProcessPaintable {
    has $.jf_gameCanvas is rw = Any;
    has $.jf_offScreenImage is rw = Any;
    has $.jf_previousImage is rw = Any;
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_drawCircularIndexUtil is rw = Any;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_BufferedGameCanvasPaintHelper or org::allbinary::game::displayable::canvas::BufferedGameCanvasPaintHelper.jclinit; }

    method jclinit() {
        return if $jci_BufferedGameCanvasPaintHelper;
        $jci_BufferedGameCanvasPaintHelper = True;
        org::allbinary::graphics::paint::ProcessPaintable.jclinit;
    }
    method jsget_MAX_IMAGES() is rw { $jci_BufferedGameCanvasPaintHelper or org::allbinary::game::displayable::canvas::BufferedGameCanvasPaintHelper.jclinit; $jsf_BufferedGameCanvasPaintHelper__MAX_IMAGES }

    method initFields_BufferedGameCanvasPaintHelper() {
        $!jf_gameCanvas = JR.c('javax::microedition::lcdui::NullCanvas').jsget_NULL_CANVAS;
        $!jf_offScreenImage = JR.newArray(JR.c('org::allbinary::game::displayable::canvas::BufferedGameCanvasPaintHelper').jsget_MAX_IMAGES, Any);
        $!jf_previousImage = JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(JR.c('org::allbinary::game::displayable::canvas::BufferedGameCanvasPaintHelper').jsget_MAX_IMAGES);
        $!jf_drawCircularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstanceAt_2(JR.i32(JR.c('org::allbinary::game::displayable::canvas::BufferedGameCanvasPaintHelper').jsget_MAX_IMAGES - 1), JR.c('org::allbinary::game::displayable::canvas::BufferedGameCanvasPaintHelper').jsget_MAX_IMAGES);
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_BufferedGameCanvasPaintHelper_1($gameCanvas is copy) {
        self.jinit_ProcessPaintable_0();
        self.initFields_BufferedGameCanvasPaintHelper();
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Longer Used'));
        self;
    }
    method process_0() {
        my $myCanvas = ($!jf_gameCanvas);
        $myCanvas.draw_1($!jf_offScreenImage[$!jf_circularIndexUtil.getIndex_0()].getGraphics_0());
        $!jf_circularIndexUtil.next_0();
        $!jf_drawCircularIndexUtil.next_0();
    }
    method paint_1($graphics is copy) {
        $!jf_previousImage = $!jf_offScreenImage[$!jf_drawCircularIndexUtil.getIndex_0()];
        $graphics.drawImage_4($!jf_previousImage, 0, 0, $!jf_anchor);
    }
}


JR.register('org::allbinary::game::displayable::canvas::BufferedGameCanvasPaintHelper', org::allbinary::game::displayable::canvas::BufferedGameCanvasPaintHelper);

