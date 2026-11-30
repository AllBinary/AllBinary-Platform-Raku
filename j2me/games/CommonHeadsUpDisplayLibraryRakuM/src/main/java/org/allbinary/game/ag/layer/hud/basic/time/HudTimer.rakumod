# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_HudTimer;

class org::allbinary::game::ag::layer::hud::basic::time::HudTimer is java::lang::Object {
    has $.jf_startTime is rw = 0;
    has $.jf_hundredthTime is rw = 0;
    has $.jf_maxTime is rw = 0;
    has $.jf_modifier is rw = 0;
    has $.jf_hundrethsString is rw = Any;
    has $.jf_totalDigits is rw = 0;
    has $.jf_primitiveLongUtil is rw = Any;
    has $.jf_MAX is rw = Any;
    has $.jf_gameTickTimeDelayHelper is rw = Any;

    submethod TWEAK() { $jci_HudTimer or org::allbinary::game::ag::layer::hud::basic::time::HudTimer.jclinit; }

    method jclinit() {
        return if $jci_HudTimer;
        $jci_HudTimer = True;
    }

    method initFields_HudTimer() {
        $!jf_startTime = JR.i32(-1);
        $!jf_hundrethsString = JR.c('org::allbinary::logic::math::PrimitiveLongSingleton').getInstance_0().jf_ZERO;
        $!jf_totalDigits = 1;
        $!jf_MAX = [76, 79, 76,];
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        self;
    }
    method jinit_HudTimer_1($maxTime is copy) {
        self.jinit_Object_0();
        self.initFields_HudTimer();
        $!jf_primitiveLongUtil = JR.c('org::allbinary::logic::math::PrimitiveLongUtil').createPowerOfTen_1($maxTime);
        $!jf_maxTime = $maxTime;
        self;
    }
    method start_0() {
        $!jf_hundredthTime = 0;
        $!jf_startTime = $!jf_gameTickTimeDelayHelper.jf_startTime;
    }
    method get_0() {
        return $!jf_hundredthTime;
    }
    method update_0() {
        my $lastLowerTime = $!jf_hundredthTime;
        my $currentTime = (JR.arith('MINUS', (JR.arith('PLUS', $!jf_modifier, $!jf_gameTickTimeDelayHelper.jf_startTime)), $!jf_startTime));
        if (($currentTime < 0)) {
            $currentTime = 0;
        }
        $!jf_hundredthTime = JR.ldiv($currentTime, 100);
        if (($!jf_hundredthTime >= $!jf_maxTime)) {
            if (($!jf_startTime > 0)) {
                $!jf_hundrethsString = $!jf_MAX;
            }
        } elsif (($lastLowerTime != $!jf_hundredthTime)) {
            $!jf_hundrethsString = $!jf_primitiveLongUtil.getCharArray_1(JR.i32($!jf_hundredthTime));
            $!jf_totalDigits = $!jf_primitiveLongUtil.getCurrentTotalDigits_0();
        }
    }
    method reduce_1($value is copy) {
        $!jf_modifier = JR.i64($!jf_modifier - $value);
    }
    method add_1($value is copy) {
        $!jf_modifier = JR.i64($!jf_modifier + $value);
    }
    method getTimeChars_0() {
        return $!jf_hundrethsString;
    }
    method getCurrentTotalDigits_0() {
        return $!jf_totalDigits;
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::time::HudTimer', org::allbinary::game::ag::layer::hud::basic::time::HudTimer);

