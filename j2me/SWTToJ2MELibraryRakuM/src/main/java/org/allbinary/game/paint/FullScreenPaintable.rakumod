# Generated Code Do Not Modify
# package org.allbinary.game.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_FullScreenPaintable;

class org::allbinary::game::paint::FullScreenPaintable is org::allbinary::graphics::paint::Paintable does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_displayInfo is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_FULLSCREEN_TEXT is rw = Any;
    has $.jf_anchor is rw = 0;
    has $.jf_Y is rw = 0;
    has $.jf_beginWidth is rw = 0;

    submethod TWEAK() { $jci_FullScreenPaintable or org::allbinary::game::paint::FullScreenPaintable.jclinit; }

    method jclinit() {
        return if $jci_FullScreenPaintable;
        $jci_FullScreenPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_FullScreenPaintable() {
        $!jf_displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_FULLSCREEN_TEXT = 'F11 - Toggle Fullscreen';
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method getInstance_0() {
        $jci_FullScreenPaintable or org::allbinary::game::paint::FullScreenPaintable.jclinit;
        return JR.c('org::allbinary::game::paint::FullScreenPaintable').new.jinit_FullScreenPaintable_0();
    }
    method jinit_FullScreenPaintable_0() {
        self.jinit_Paintable_0();
        self.initFields_FullScreenPaintable();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_Y = JR.i32(4 * $font.getHeight_0());
        $!jf_beginWidth = (JR.shr($font.stringWidth_1($!jf_FULLSCREEN_TEXT), 1));
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        my $halfWidth = $!jf_displayInfo.getLastHalfWidth_0();
        my $height = $!jf_displayInfo.getLastHeight_0();
        $graphics.drawString_4($!jf_FULLSCREEN_TEXT, JR.i32($halfWidth - $!jf_beginWidth), JR.i32($height - $!jf_Y), $!jf_anchor);
    }
}


JR.register('org::allbinary::game::paint::FullScreenPaintable', org::allbinary::game::paint::FullScreenPaintable);

