# Generated Code Do Not Modify
# package org.allbinary.graphics.draw
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_CanvasDrawLineString;
my $jsf_CanvasDrawLineString__NULL_CANVAS_DRAW_LINE_STRING = Any;

class org::allbinary::graphics::draw::CanvasDrawLineString is java::lang::Object does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_drawStringUtil is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_x is rw = 0;
    has $.jf_y is rw = 0;
    has $.jf_fontHeight is rw = 0;

    submethod TWEAK() { $jci_CanvasDrawLineString or org::allbinary::graphics::draw::CanvasDrawLineString.jclinit; }

    method jclinit() {
        return if $jci_CanvasDrawLineString;
        $jci_CanvasDrawLineString = True;
        $jsf_CanvasDrawLineString__NULL_CANVAS_DRAW_LINE_STRING = JR.c('org::allbinary::graphics::draw::CanvasDrawLineString').new.jinit_CanvasDrawLineString_2(0, 0);
    }
    method jsget_NULL_CANVAS_DRAW_LINE_STRING() is rw { $jci_CanvasDrawLineString or org::allbinary::graphics::draw::CanvasDrawLineString.jclinit; $jsf_CanvasDrawLineString__NULL_CANVAS_DRAW_LINE_STRING }

    method initFields_CanvasDrawLineString() {
        $!jf_drawStringUtil = JR.c('org::allbinary::graphics::draw::DrawStringUtil').getInstance_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_fontHeight = 0;
        self;
    }
    method jinit_CanvasDrawLineString_2($x is copy, $y is copy) {
        self.jinit_Object_0();
        self.initFields_CanvasDrawLineString();
        $!jf_x = $x;
        $!jf_y = $y;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_fontHeight = $font.getHeight_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method paint_3($graphics is copy, $string is copy, $line is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $!jf_drawStringUtil.drawCenterString_6($graphics, $string, 0, $string.length_0(), $!jf_x, JR.i32($!jf_y + (JR.i32($line * $!jf_fontHeight))));
    }
}


JR.register('org::allbinary::graphics::draw::CanvasDrawLineString', org::allbinary::graphics::draw::CanvasDrawLineString);

