# Generated Code Do Not Modify
# package org.allbinary.game.paint
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_AboutPaintable;

class org::allbinary::game::paint::AboutPaintable is org::allbinary::graphics::paint::Paintable does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_displayInfoSingleton is rw = Any;
    has $.jf_ABOUT is rw = Any;
    has $.jf_info is rw = Any;
    has $.jf_developers is rw = Any;
    has $.jf_paintableArray is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_charHeight is rw = 0;
    has $.jf_aboutBeginWidth is rw = 0;
    has $.jf_infoBeginWidth is rw = Any;
    has $.jf_developersBeginWidth is rw = Any;
    has $.jf_anchor is rw = 0;

    submethod TWEAK() { $jci_AboutPaintable or org::allbinary::game::paint::AboutPaintable.jclinit; }

    method jclinit() {
        return if $jci_AboutPaintable;
        $jci_AboutPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_AboutPaintable() {
        $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_ABOUT = JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0().jf_ABOUT;
        $!jf_paintableArray = [self,];
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        self;
    }
    method getInstance_2($info is copy, $developers is copy) {
        $jci_AboutPaintable or org::allbinary::game::paint::AboutPaintable.jclinit;
        return JR.c('org::allbinary::game::paint::AboutPaintable').new.jinit_AboutPaintable_2($info, $developers);
    }
    method jinit_AboutPaintable_2($info is copy, $developers is copy) {
        self.jinit_Paintable_0();
        self.initFields_AboutPaintable();
        $!jf_info = $info;
        $!jf_infoBeginWidth = JR.newArray($!jf_info.elems, 0);
        $!jf_developers = $developers;
        $!jf_developersBeginWidth = JR.newArray($!jf_developers.elems, 0);
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_charHeight = $font.getHeight_0();
        $!jf_aboutBeginWidth = (JR.shr($font.stringWidth_1($!jf_ABOUT), 1));
        my $infoSize = $!jf_info.elems;
        {
            my $index = 0;
            loop (; ($index < $infoSize); JR.inc('INT', $index, 1)) {
            $!jf_infoBeginWidth[$index] = (JR.shr($font.stringWidth_1($!jf_info[$index]), 1));
        }
        }
        my $size = $!jf_developers.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_developersBeginWidth[$index] = (JR.shr($font.stringWidth_1($!jf_developers[$index]), 1));
        }
        }
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method getPaintableArrayInstance_0() {
        return $!jf_paintableArray;
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        my $halfWidth = $!jf_displayInfoSingleton.getLastHalfWidth_0();
        $graphics.drawString_4($!jf_ABOUT, JR.i32($halfWidth - $!jf_aboutBeginWidth), JR.i32(2 * $!jf_charHeight), $!jf_anchor);
        my $infoSize = $!jf_info.elems;
        {
            my $index = 0;
            loop (; ($index < $infoSize); JR.inc('INT', $index, 1)) {
            $graphics.drawString_4($!jf_info[$index], JR.i32($halfWidth - $!jf_infoBeginWidth[$index]), JR.i32((JR.i32(4 + $index)) * $!jf_charHeight), $!jf_anchor);
        }
        }
        my $size = $!jf_developers.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $graphics.drawString_4($!jf_developers[$index], JR.i32($halfWidth - $!jf_developersBeginWidth[$index]), JR.i32((JR.i32(JR.i32(5 + $infoSize) + $index)) * $!jf_charHeight), $!jf_anchor);
        }
        }
    }
}


JR.register('org::allbinary::game::paint::AboutPaintable', org::allbinary::game::paint::AboutPaintable);

