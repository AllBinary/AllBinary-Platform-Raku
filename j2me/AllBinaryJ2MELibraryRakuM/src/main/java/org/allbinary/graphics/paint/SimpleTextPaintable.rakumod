# Generated Code Do Not Modify
# package org.allbinary.graphics.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_SimpleTextPaintable;

class org::allbinary::graphics::paint::SimpleTextPaintable is org::allbinary::graphics::paint::Paintable does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_displayInfoSingleton is rw = Any;
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_text is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_topScoresWidth is rw = 0;
    has $.jf_fontHeight is rw = 0;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_SimpleTextPaintable or org::allbinary::graphics::paint::SimpleTextPaintable.jclinit; }

    method jclinit() {
        return if $jci_SimpleTextPaintable;
        $jci_SimpleTextPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_SimpleTextPaintable() {
        $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_topScoresWidth = 0;
        $!jf_fontHeight = 0;
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method jinit_SimpleTextPaintable_2($text is copy, $basicColor is copy) {
        self.jinit_Paintable_0();
        self.initFields_SimpleTextPaintable();
        $!jf_text = $text;
        $!jf_basicColor = $basicColor;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_topScoresWidth = (JR.shr($font.stringWidth_1($!jf_text), 1));
        $!jf_fontHeight = $font.getHeight_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        my $width = $!jf_displayInfoSingleton.getLast_0()[$!jf_displayInfoSingleton.jf_WIDTH];
        $graphics.setColor_1(self.getBasicColorP_0().intValue_0());
        $graphics.drawString_4($!jf_text, JR.i32((JR.shr($width, 1)) - $!jf_topScoresWidth), $!jf_fontHeight, $!jf_anchor);
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
    method setText_1($text is copy) {
        $!jf_text = $text;
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
    }
    method getText_0() {
        return $!jf_text;
    }
}


JR.register('org::allbinary::graphics::paint::SimpleTextPaintable', org::allbinary::graphics::paint::SimpleTextPaintable);

