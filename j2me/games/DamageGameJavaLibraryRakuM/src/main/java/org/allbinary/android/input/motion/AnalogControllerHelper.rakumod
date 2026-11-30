# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnalogControllerHelper;

class org::allbinary::android::input::motion::AnalogControllerHelper is java::lang::Object {
    has $.jf_reduceTimeFactor is rw = 0;
    has $.jf_SCALE_VALUE is rw = 0;
    has $.jf_rightTimeElapsedHelper is rw = Any;
    has $.jf_leftTimeElapsedHelper is rw = Any;
    has $.jf_downTimeElapsedHelper is rw = Any;
    has $.jf_upTimeElapsedHelper is rw = Any;

    submethod TWEAK() { $jci_AnalogControllerHelper or org::allbinary::android::input::motion::AnalogControllerHelper.jclinit; }

    method jclinit() {
        return if $jci_AnalogControllerHelper;
        $jci_AnalogControllerHelper = True;
    }

    method initFields_AnalogControllerHelper() {
        $!jf_SCALE_VALUE = JR.c('org::allbinary::android::input::motion::AnalogControllerConfigurationFactory').getInstance_0().jf_SCALE_VALUE;
        $!jf_rightTimeElapsedHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        $!jf_leftTimeElapsedHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        $!jf_downTimeElapsedHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        $!jf_upTimeElapsedHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        self;
    }
    method jinit_AnalogControllerHelper_1($reduceTimeFactor is copy) {
        self.jinit_Object_0();
        self.initFields_AnalogControllerHelper();
        $!jf_reduceTimeFactor = $reduceTimeFactor;
        self;
    }
    method right_2($collidableDestroyableDamageableLayer is copy, $xAnalogValue is copy) {
        $!jf_rightTimeElapsedHelper.jf_delay = (JR.shr((JR.i32($!jf_SCALE_VALUE - $xAnalogValue)), $!jf_reduceTimeFactor));
        if ($!jf_rightTimeElapsedHelper.isTimeTNT_0()) {
            $collidableDestroyableDamageableLayer.right_0();
        }
    }
    method left_2($collidableDestroyableDamageableLayer is copy, $xAnalogValue is copy) {
        $!jf_leftTimeElapsedHelper.jf_delay = (JR.shr((JR.i32($!jf_SCALE_VALUE + $xAnalogValue)), $!jf_reduceTimeFactor));
        if ($!jf_leftTimeElapsedHelper.isTimeTNT_0()) {
            $collidableDestroyableDamageableLayer.left_0();
        }
    }
    method up_2($collidableDestroyableDamageableLayer is copy, $xAnalogValue is copy) {
        $!jf_upTimeElapsedHelper.jf_delay = (JR.shr((JR.i32($!jf_SCALE_VALUE - $xAnalogValue)), $!jf_reduceTimeFactor));
        if ($!jf_upTimeElapsedHelper.isTimeTNT_0()) {
            $collidableDestroyableDamageableLayer.up_0();
        }
    }
    method down_2($collidableDestroyableDamageableLayer is copy, $xAnalogValue is copy) {
        $!jf_downTimeElapsedHelper.jf_delay = (JR.shr((JR.i32($!jf_SCALE_VALUE + $xAnalogValue)), $!jf_reduceTimeFactor));
        if ($!jf_downTimeElapsedHelper.isTimeTNT_0()) {
            $collidableDestroyableDamageableLayer.down_0();
        }
    }
}


JR.register('org::allbinary::android::input::motion::AnalogControllerHelper', org::allbinary::android::input::motion::AnalogControllerHelper);

