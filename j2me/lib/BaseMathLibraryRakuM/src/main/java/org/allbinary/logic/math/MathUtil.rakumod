# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_MathUtil;
my $jsf_MathUtil__instance = Any;

class org::allbinary::logic::math::MathUtil is java::lang::Object {
    has $.jf_ACCURACY is rw = 0;

    submethod TWEAK() { $jci_MathUtil or org::allbinary::logic::math::MathUtil.jclinit; }

    method jclinit() {
        return if $jci_MathUtil;
        $jci_MathUtil = True;
        $jsf_MathUtil__instance = JR.c('org::allbinary::logic::math::MathUtil').new.jinit_MathUtil_0();
    }
    method jsget_instance() is rw { $jci_MathUtil or org::allbinary::logic::math::MathUtil.jclinit; $jsf_MathUtil__instance }

    method initFields_MathUtil() {
        $!jf_ACCURACY = 100;
        self;
    }

    method jinit_MathUtil_0() {
        self.jinit_Object_0();
        self.initFields_MathUtil();
        self;
    }
    method getInstance_0() {
        $jci_MathUtil or org::allbinary::logic::math::MathUtil.jclinit;
        return $jsf_MathUtil__instance;
    }
    method getTotalDigits_1($digits is copy) {
        my $total = 0;
        while (($digits > 0)) {
            $digits = JR.idiv($digits, 10);
            JR.inc('INT', $total, 1);
        }
        return $total;
    }
    method sqrt_1($value is copy) {
        if (($value <= 1)) {
            return $value;
        }
        my $accumulated = JR.shr($value, 1);
        my $result = JR.shr((JR.i32($accumulated + (JR.idiv($value, $accumulated)))), 1);
        repeat {
            $accumulated = $result;
            $result = JR.shr((JR.i32($accumulated + (JR.idiv($value, $accumulated)))), 1);
        } while (($accumulated > $result));
        return $accumulated;
    }
    method sqrtd_1($x is copy) {
        if (($x == 0)) {
            return JR.d(JR.f32(0.0e0));
        }
        if (($x < 0)) {
            return JR.d((-JR.f32(1.0e0)));
        }
        my $result = JR.d($x);
        {
            my $index = 0;
            loop (; ($index < $!jf_ACCURACY); JR.inc('INT', $index, 1)) {
            $result = JR.ddiv((($result + (JR.ddiv(JR.d($x), $result)))), 2.0e0);
        }
        }
        return $result;
    }
    method abs_1($value is copy) {
        return ((($value < 0)) ?? JR.i32(-$value) !! $value);
    }
    method abslong_1($value is copy) {
        return ((($value < 0)) ?? JR.i64(-$value) !! $value);
    }
    method min_2($value is copy, $value2 is copy) {
        return ((($value <= $value2)) ?? $value !! $value2);
    }
    method max_2($value is copy, $value2 is copy) {
        return ((($value >= $value2)) ?? $value !! $value2);
    }
}


JR.register('org::allbinary::logic::math::MathUtil', org::allbinary::logic::math::MathUtil);

