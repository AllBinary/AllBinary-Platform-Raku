# Generated Code Do Not Modify
# package org.allbinary.game.paint.help
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_HelpPaintable;

class org::allbinary::game::paint::help::HelpPaintable is org::allbinary::graphics::paint::Paintable does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_displayInfo is rw = Any;
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_anchor is rw = 0;
    has $.jf_title is rw = Any;
    has $.jf_inputInfo is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_titleBeginWidth is rw = 0;
    has $.jf_beginWidthArray is rw = Any;
    has $.jf_charHeight is rw = 0;

    submethod TWEAK() { $jci_HelpPaintable or org::allbinary::game::paint::help::HelpPaintable.jclinit; }

    method jclinit() {
        return if $jci_HelpPaintable;
        $jci_HelpPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_HelpPaintable() {
        $!jf_displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        $!jf_inputInfo = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0();
        $!jf_beginWidthArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY;
        self;
    }
    method jinit_HelpPaintable_3($title is copy, $backgroundBasicColor is copy, $basicColor is copy) {
        self.jinit_Paintable_0();
        self.initFields_HelpPaintable();
        $!jf_title = $title;
        $!jf_basicColor = $basicColor;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_titleBeginWidth = (JR.shr($font.stringWidth_1($!jf_title), 1));
        $!jf_charHeight = $font.getHeight_0();
        my $size = $!jf_inputInfo.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_beginWidthArray[$index] = (JR.shr($font.stringWidth_1($!jf_inputInfo[$index]), 1));
        }
        }
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method setInputInfoP_1($inputInfo is copy) {
        $!jf_inputInfo = $inputInfo;
        $!jf_beginWidthArray = JR.newArray($!jf_inputInfo.elems, 0);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        my $halfWidth = $!jf_displayInfo.getLastHalfWidth_0();
        $graphics.setColor_1($!jf_basicColor.intValue_0());
        $graphics.drawString_4($!jf_title, JR.i32($halfWidth - $!jf_titleBeginWidth), $!jf_charHeight, $!jf_anchor);
        my $size = $!jf_inputInfo.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $graphics.drawString_4($!jf_inputInfo[$index], JR.i32($halfWidth - $!jf_beginWidthArray[$index]), JR.i32((JR.i32($index + 3)) * $!jf_charHeight), $!jf_anchor);
        }
        }
    }
}


JR.register('org::allbinary::game::paint::help::HelpPaintable', org::allbinary::game::paint::help::HelpPaintable);

