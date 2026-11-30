# Generated Code Do Not Modify
# package org.allbinary.logic.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicDecimal;
my $jsf_BasicDecimal__ZERO_BIGDECIMAL = Any;

class org::allbinary::logic::math::BasicDecimal is java::lang::Object {
    has $.jf_units is rw = 0;
    has $.jf_scaled is rw = 0;
    has $.jf_factor is rw = 0;
    has $.jf_factorValue is rw = 0;

    submethod TWEAK() { $jci_BasicDecimal or org::allbinary::logic::math::BasicDecimal.jclinit; }

    method jclinit() {
        return if $jci_BasicDecimal;
        $jci_BasicDecimal = True;
        $jsf_BasicDecimal__ZERO_BIGDECIMAL = JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1(0);
    }
    method jsget_ZERO_BIGDECIMAL() is rw { $jci_BasicDecimal or org::allbinary::logic::math::BasicDecimal.jclinit; $jsf_BasicDecimal__ZERO_BIGDECIMAL }

    method initFields_BasicDecimal() {
        $!jf_factor = JR.c('org::allbinary::logic::math::ScaleFactorFactory').getInstance_0().jf_DEFAULT_SCALE_FACTOR;
        $!jf_factorValue = JR.c('org::allbinary::logic::math::ScaleFactorFactory').getInstance_0().jf_DEFAULT_SCALE_VALUE;
        self;
    }
    method createBigDecimal_1($bigDecimal is copy) {
        $jci_BasicDecimal or org::allbinary::logic::math::BasicDecimal.jclinit;
        return JR.c('org::allbinary::logic::math::BasicDecimal').new.jinit_BasicDecimal_1($bigDecimal.getUnscaled_0());
    }
    method jinit_BasicDecimal_1($units is copy) {
        self.jinit_Object_0();
        self.initFields_BasicDecimal();
        $!jf_units = $units;
        self.updateScaled_0();
        self;
    }
    method setint_1($value is copy) {
        $!jf_units = $value;
        self.updateScaled_0();
    }
    method setlong_1($value is copy) {
        $!jf_units = $value;
        self.updateScaled_0();
    }
    method set_1($bigDecimal is copy) {
        $!jf_units = $bigDecimal.getUnscaled_0();
        self.updateScaled_0();
    }
    method addint_1($value is copy) {
        $!jf_units = JR.i64($!jf_units + $value);
        self.updateScaled_0();
    }
    method addlong_1($value is copy) {
        $!jf_units = JR.i64($!jf_units + $value);
        self.updateScaled_0();
    }
    method add_1($bigDecimal is copy) {
        $!jf_units = JR.i64($!jf_units + $bigDecimal.getUnscaled_0());
        self.updateScaled_0();
    }
    method subtractint_1($value is copy) {
        $!jf_units = JR.i64($!jf_units - $value);
        self.updateScaled_0();
    }
    method subtractlong_1($value is copy) {
        $!jf_units = JR.i64($!jf_units - $value);
        self.updateScaled_0();
    }
    method subtract_1($bigDecimal is copy) {
        $!jf_units = JR.i64($!jf_units - $bigDecimal.getUnscaled_0());
        self.updateScaled_0();
    }
    method multiplyint_1($value is copy) {
        $!jf_units = JR.i64($!jf_units * $value);
        self.updateScaled_0();
    }
    method multiplylong_1($value is copy) {
        $!jf_units = JR.i64($!jf_units * $value);
        self.updateScaled_0();
    }
    method multiply_1($bigDecimal is copy) {
        $!jf_units = JR.i64($!jf_units * $bigDecimal.getUnscaled_0());
        self.updateScaled_0();
    }
    method divideint_1($value is copy) {
        $!jf_units = JR.ldiv($!jf_units, $value);
        self.updateScaled_0();
    }
    method dividelong_1($value is copy) {
        $!jf_units = JR.ldiv($!jf_units, $value);
        self.updateScaled_0();
    }
    method divide_1($bigDecimal is copy) {
        $!jf_units = JR.ldiv($!jf_units, $bigDecimal.getUnscaled_0());
        self.updateScaled_0();
    }
    method getUnscaled_0() {
        return $!jf_units;
    }
    method updateScaled_0() {
        $!jf_scaled = JR.i32((JR.ldiv($!jf_units, $!jf_factorValue)));
    }
    method getScaled_0() {
        return $!jf_scaled;
    }
    method toString_0() {
        return JR.c('java::lang::Long').toString_1($!jf_units);
    }
    method getScaledFactor_0() {
        return $!jf_factor;
    }
    method getScaledFactorValue_0() {
        return $!jf_factorValue;
    }
}


JR.register('org::allbinary::logic::math::BasicDecimal', org::allbinary::logic::math::BasicDecimal);

