# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::InitUpdatePaintable;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_StartIntermissionPaintable;

class org::allbinary::game::displayable::canvas::StartIntermissionPaintable is org::allbinary::graphics::paint::InitUpdatePaintable does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_fontDebugFactory is rw = Any;
    has $.jf_basicSetColorUtil is rw = Any;
    has $.jf_gameCanvas is rw = Any;
    has $.jf_stringArray is rw = Any;
    has $.jf_fontSize is rw = 0;
    has $.jf_font is rw = Any;
    has $.jf_lastWidth is rw = Any;
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_basicColor is rw = Any;
    has $.jf_color is rw = 0;
    has $.jf_lineYOffsetArray is rw = Any;
    has $.jf_hasChanged is rw = False;
    has $.jf_anchor is rw = 0;
    has $.jf_fontHeightP is rw = 0;
    has $.jf_BEGIN_LEVEL is rw = Any;
    has $.jf_EMPTY_STRING is rw = Any;

    submethod TWEAK() { $jci_StartIntermissionPaintable or org::allbinary::game::displayable::canvas::StartIntermissionPaintable.jclinit; }

    method jclinit() {
        return if $jci_StartIntermissionPaintable;
        $jci_StartIntermissionPaintable = True;
        org::allbinary::graphics::paint::InitUpdatePaintable.jclinit;
    }

    method initFields_StartIntermissionPaintable() {
        $!jf_fontDebugFactory = JR.c('org::allbinary::graphics::font::FontDebugFactory').getInstance_0();
        $!jf_basicSetColorUtil = JR.c('org::allbinary::graphics::color::BasicColorSetUtil').getInstance_0();
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK;
        $!jf_lineYOffsetArray = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY;
        $!jf_hasChanged = True;
        $!jf_anchor = JR.c('org::allbinary::graphics::Anchor').jsget_TOP_LEFT;
        $!jf_BEGIN_LEVEL = 'Begin Level ';
        $!jf_EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_StartIntermissionPaintable_4($gameCanvas is copy, $stringArray is copy, $basicColor is copy, $font is copy) {
        self.jinit_InitUpdatePaintable_0();
        self.initFields_StartIntermissionPaintable();
        $!jf_gameCanvas = $gameCanvas;
        $!jf_stringArray = $stringArray;
        $!jf_lastWidth = JR.newArray($!jf_stringArray.elems, 0);
        self.setBasicColorP_1($basicColor);
        $!jf_color = $basicColor.intValue_0();
        $!jf_fontSize = $font.getSize_0();
        $!jf_font = $font;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_fontHeightP = $font.getHeight_0();
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        my $existingFont = $graphics.getFont_0();
        $!jf_fontDebugFactory.setFont_2($!jf_font, $graphics);
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_basicSetColorUtil.setBasicColorP3_3($graphics, $!jf_basicColor, $!jf_color);
        my $beginWidth = 0;
        {
            my $index = JR.i32($!jf_lineYOffsetArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            if ($!jf_hasChanged) {
                $!jf_lastWidth[$index] = (JR.shr($graphics.getFont_0().stringWidth_1($!jf_stringArray[$index]), 1));
            }
            $beginWidth = $!jf_lastWidth[$index];
            $graphics.drawString_4($!jf_stringArray[$index], JR.i32($displayInfo.getLastHalfWidth_0() - $beginWidth), JR.i32($displayInfo.getLastHalfHeight_0() - $!jf_lineYOffsetArray[$index]), $!jf_anchor);
        }
        }
        $!jf_hasChanged = False;
        $!jf_fontDebugFactory.setFont_2($existingFont, $graphics);
    }
    method update_0() {
        my $level = $!jf_gameCanvas.getLayerManager_0().getGameInfo_0().getCurrentLevel_0();
        $!jf_stringArray[0] = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_BEGIN_LEVEL).appendint_1($level).toString_0();
        {
            my $index = JR.i32($!jf_stringArray.elems - 1);
            loop (; ($index >= 1); JR.inc('INT', $index, -1)) {
            $!jf_stringArray[$index] = $!jf_EMPTY_STRING;
        }
        }
    }
    method setBasicColorP_1($basicColor is copy) {
        $!jf_basicColor = $basicColor;
    }
    method getBasicColorP_0() {
        return $!jf_basicColor;
    }
}


JR.register('org::allbinary::game::displayable::canvas::StartIntermissionPaintable', org::allbinary::game::displayable::canvas::StartIntermissionPaintable);

