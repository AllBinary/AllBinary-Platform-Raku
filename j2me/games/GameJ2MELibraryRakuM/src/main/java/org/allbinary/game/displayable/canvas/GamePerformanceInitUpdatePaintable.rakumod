# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::InitUpdatePaintable;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_GamePerformanceInitUpdatePaintable;

class org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable is org::allbinary::graphics::paint::InitUpdatePaintable does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_halfHeight is rw = 0;
    has $.jf_yArray is rw = Any;
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_baseRefreshHelperCharArray is rw = Any;
    has $.jf_defaultStringWidth is rw = 0;
    has $.jf_RED is rw = 0;

    submethod TWEAK() { $jci_GamePerformanceInitUpdatePaintable or org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable.jclinit; }

    method jclinit() {
        return if $jci_GamePerformanceInitUpdatePaintable;
        $jci_GamePerformanceInitUpdatePaintable = True;
        org::allbinary::graphics::paint::InitUpdatePaintable.jclinit;
    }

    method initFields_GamePerformanceInitUpdatePaintable() {
        $!jf_halfHeight = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().getLastHalfHeight_0();
        $!jf_yArray = [JR.i32($!jf_halfHeight + 30), JR.i32($!jf_halfHeight + 30), JR.i32(JR.i32($!jf_halfHeight + 30) + 15), JR.i32(JR.i32($!jf_halfHeight + 30) + 15), JR.i32(JR.i32($!jf_halfHeight + 30) + 30), JR.i32(JR.i32($!jf_halfHeight + 30) + 30), JR.i32(JR.i32($!jf_halfHeight + 30) + 45), JR.i32(JR.i32($!jf_halfHeight + 30) + 45),];
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_baseRefreshHelperCharArray = JR.newArray2(0, 0, 0);
        $!jf_RED = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED.intValue_0();
        self;
    }

    method jinit_GamePerformanceInitUpdatePaintable_0() {
        self.jinit_InitUpdatePaintable_0();
        self.initFields_GamePerformanceInitUpdatePaintable();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        $!jf_defaultStringWidth = JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultStringWidth_2($font, 2);
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method init_0() {
    }
    method update_0() {
        $!jf_baseRefreshHelperCharArray = JR.c('org::allbinary::canvas::GameStatisticsFactory').getInstance_0().to2DCharArray_0();
    }
    method paint_1($graphics is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $graphics.setColor_1($!jf_RED);
        my $charArray = Any;
        my $charArray2 = Any;
        my $size2 = 0;
        my $size3 = 0;
        my $size = JR.i32($!jf_baseRefreshHelperCharArray.elems - 2);
        {
            my $index = $size;
            loop (; ($index >= 0); $index = JR.i32($index - 2)) {
            $charArray = $!jf_baseRefreshHelperCharArray[$index];
            $charArray2 = $!jf_baseRefreshHelperCharArray[JR.i32($index + 1)];
            $size2 = $charArray.elems;
            $size3 = $charArray2.elems;
            $graphics.drawChars_6($charArray, 0, $size2, 0, $!jf_yArray[$index], 0);
            $graphics.drawChars_6($charArray2, 0, $size3, JR.i32($size2 * $!jf_defaultStringWidth), $!jf_yArray[JR.i32($index + 1)], 0);
        }
        }
    }
}


JR.register('org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable', org::allbinary::game::displayable::canvas::GamePerformanceInitUpdatePaintable);

