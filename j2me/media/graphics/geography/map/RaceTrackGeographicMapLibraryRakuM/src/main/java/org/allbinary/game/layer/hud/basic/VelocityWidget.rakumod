# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::graphics::hud::BasicHud;
my $jci_VelocityWidget;

class org::allbinary::game::layer::hud::basic::VelocityWidget is org::allbinary::game::graphics::hud::BasicHud {
    has $.jf_KILOMETERS_PER_HOUR_STR is rw = Any;
    has $.jf_totalChars is rw = 0;
    has $.jf_velocity is rw = 0;
    has $.jf_maxVelocity is rw = 0;
    has $.jf_string is rw = Any;
    has $.jf_totalDigits is rw = 0;
    has $.jf_powerOfTenVelocity is rw = 0;
    has $.jf_primitiveLongUtil is rw = Any;
    has $.jf_offset is rw = 0;
    has $.jf_offset2 is rw = 0;

    submethod TWEAK() { $jci_VelocityWidget or org::allbinary::game::layer::hud::basic::VelocityWidget.jclinit; }

    method jclinit() {
        return if $jci_VelocityWidget;
        $jci_VelocityWidget = True;
        org::allbinary::game::graphics::hud::BasicHud.jclinit;
    }

    method initFields_VelocityWidget() {
        $!jf_KILOMETERS_PER_HOUR_STR = [32, 107, 109, 47, 104,];
        $!jf_totalChars = $!jf_KILOMETERS_PER_HOUR_STR.elems;
        $!jf_string = JR.c('org::allbinary::logic::math::PrimitiveLongSingleton').getInstance_0().jf_ZERO;
        $!jf_totalDigits = 1;
        $!jf_offset = 0;
        $!jf_offset2 = 0;
        self;
    }
    method jinit_VelocityWidget_4($powerOfTenVelocity is copy, $location is copy, $direction is copy, $basicColor is copy) {
        self.jinit_BasicHud_4($location, $direction, 2, $basicColor);
        self.initFields_VelocityWidget();
        $!jf_powerOfTenVelocity = $powerOfTenVelocity;
        $!jf_maxVelocity = $powerOfTenVelocity;
        $!jf_velocity = 0;
        $!jf_primitiveLongUtil = JR.c('org::allbinary::logic::math::PrimitiveLongUtil').createPowerOfTen_1($powerOfTenVelocity);
        self.jf_updateMaxHeight = 14;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $font = $graphics.getFont_0();
        self.jf_updateMaxWidth = JR.i32($font.getSize_0() * (JR.i32(JR.i32(5 + JR.c('org::allbinary::logic::math::MathUtil').getInstance_0().getTotalDigits_1($!jf_powerOfTenVelocity)) + 1)));
        self.org::allbinary::game::graphics::hud::BasicHud::updateMeasurement_1($graphics);
        $!jf_offset = JR.i32(JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultStringWidth_2($font, $!jf_primitiveLongUtil.getMaxDigits_0()) + JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultStringWidth_2($font, 2));
        $!jf_offset2 = JR.i32(JR.i32($!jf_offset - JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultStringWidth_2($font, $!jf_totalDigits)) - JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultStringWidth_2($font, 2));
    }
    method get_0() {
        return $!jf_velocity;
    }
    method add_1($value is copy) {
        self.set_1(JR.i32($!jf_velocity + $value));
    }
    method set_1($value is copy) {
        my $lastVelocity = $!jf_velocity;
        $!jf_velocity = $value;
        if (($!jf_velocity > $!jf_maxVelocity)) {
            $!jf_velocity = 0;
        }
        if (($lastVelocity != $!jf_velocity)) {
            $!jf_string = $!jf_primitiveLongUtil.getCharArray_1(JR.i32($!jf_velocity * 18));
            if (JR.c('org::allbinary::graphics::opengles::OpenGLFeatureUtil').getInstance_0().isAnyThreed_0()) {
                $!jf_totalDigits = JR.i32($!jf_primitiveLongUtil.getCurrentTotalDigits_0() + 1);
            } else {
                $!jf_totalDigits = $!jf_primitiveLongUtil.getCurrentTotalDigits_0();
            }
            self.jf_myFontProcessor = self.jf_updateMyFontProcessor;
        }
    }
    method reduce_1($value is copy) {
        self.set_1(JR.i32($!jf_velocity - $value));
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::graphics::hud::BasicHud::paintDXY_9($graphics, $!jf_string, 0, $!jf_totalDigits, $!jf_KILOMETERS_PER_HOUR_STR, 0, $!jf_totalChars, $!jf_offset2, $!jf_offset);
    }
}


JR.register('org::allbinary::game::layer::hud::basic::VelocityWidget', org::allbinary::game::layer::hud::basic::VelocityWidget);

