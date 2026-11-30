# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.time
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::graphics::hud::BasicHud;
my $jci_TimeHudWidget;

class org::allbinary::game::ag::layer::hud::basic::time::TimeHudWidget is org::allbinary::game::graphics::hud::BasicHud {
    has $.jf_TIME_STRING is rw = Any;
    has $.jf_TIME_CHAR_ARRAY is rw = Any;
    has $.jf_offset is rw = 0;
    has $.jf_string is rw = Any;
    has $.jf_totalDigits is rw = 0;
    has $.jf_timer is rw = Any;

    submethod TWEAK() { $jci_TimeHudWidget or org::allbinary::game::ag::layer::hud::basic::time::TimeHudWidget.jclinit; }

    method jclinit() {
        return if $jci_TimeHudWidget;
        $jci_TimeHudWidget = True;
        org::allbinary::game::graphics::hud::BasicHud.jclinit;
    }

    method initFields_TimeHudWidget() {
        $!jf_TIME_STRING = 'Time ';
        $!jf_TIME_CHAR_ARRAY = [84, 105, 109, 101, 32,];
        $!jf_string = JR.c('org::allbinary::logic::math::PrimitiveLongSingleton').getInstance_0().jf_ZERO;
        $!jf_totalDigits = 1;
        self;
    }
    method getInstance_4($location is copy, $direction is copy, $basicColor is copy, $timer is copy) {
        $jci_TimeHudWidget or org::allbinary::game::ag::layer::hud::basic::time::TimeHudWidget.jclinit;
        return JR.c('org::allbinary::game::ag::layer::hud::basic::time::TimeHudWidget').new.jinit_TimeHudWidget_5($location, $direction, 2, $basicColor, $timer);
    }
    method jinit_TimeHudWidget_5($location is copy, $direction is copy, $bufferZone is copy, $basicColor is copy, $timer is copy) {
        self.jinit_BasicHud_4($location, $direction, $bufferZone, $basicColor);
        self.initFields_TimeHudWidget();
        $!jf_timer = $timer;
        self.set_0();
        self.jf_updateMaxHeight = 14;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        self.jf_updateMaxWidth = JR.i32($font.getSize_0() * 5);
        $!jf_offset = JR.i32($font.stringWidth_1($!jf_TIME_STRING) + JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultStringWidth_2($font, 3));
        self.org::allbinary::game::graphics::hud::BasicHud::updateMeasurement_1($graphics);
    }
    method update_0() {
        $!jf_timer.update_0();
        self.set_0();
    }
    method set_0() {
        $!jf_string = $!jf_timer.getTimeChars_0();
        $!jf_totalDigits = $!jf_timer.getCurrentTotalDigits_0();
    }
    method getTimer_0() {
        return $!jf_timer;
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::graphics::hud::BasicHud::paintDX_8($graphics, $!jf_TIME_CHAR_ARRAY, 0, $!jf_TIME_CHAR_ARRAY.elems, $!jf_string, 0, $!jf_totalDigits, $!jf_offset);
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::time::TimeHudWidget', org::allbinary::game::ag::layer::hud::basic::time::TimeHudWidget);

