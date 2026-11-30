# Generated Code Do Not Modify
# package org.allbinary.game.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_OwnershipPaintable;

class org::allbinary::game::paint::OwnershipPaintable is org::allbinary::graphics::paint::Paintable does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_displayInfo is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_COPYRIGHT is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_color is rw = 0;
    has $.jf_anchor is rw = 0;
    has $.jf_COPYRIGHT_Y is rw = 0;
    has $.jf_beginWidth is rw = 0;

    submethod TWEAK() { $jci_OwnershipPaintable or org::allbinary::game::paint::OwnershipPaintable.jclinit; }

    method jclinit() {
        return if $jci_OwnershipPaintable;
        $jci_OwnershipPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_OwnershipPaintable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_COPYRIGHT = 'AllBinary Copyright (c) 2011';
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE;
        $!jf_color = $!jf_basicColor.intValue_0();
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method getInstance_0() {
        $jci_OwnershipPaintable or org::allbinary::game::paint::OwnershipPaintable.jclinit;
        return JR.c('org::allbinary::game::paint::OwnershipPaintable').new.jinit_OwnershipPaintable_0();
    }
    method jinit_OwnershipPaintable_0() {
        self.jinit_Paintable_0();
        self.initFields_OwnershipPaintable();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_COPYRIGHT_Y = JR.i32(2 * $font.getHeight_0());
        $!jf_beginWidth = (JR.shr($font.stringWidth_1($!jf_COPYRIGHT), 1));
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
        $!jf_color = $basicColor.intValue_0();
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $graphics.setColor_1($!jf_color);
        my $halfWidth = $!jf_displayInfo.getLastHalfWidth_0();
        my $height = $!jf_displayInfo.getLastHeight_0();
        $graphics.drawString_4($!jf_COPYRIGHT, JR.i32($halfWidth - $!jf_beginWidth), JR.i32($height - $!jf_COPYRIGHT_Y), $!jf_anchor);
    }
}


JR.register('org::allbinary::game::paint::OwnershipPaintable', org::allbinary::game::paint::OwnershipPaintable);

