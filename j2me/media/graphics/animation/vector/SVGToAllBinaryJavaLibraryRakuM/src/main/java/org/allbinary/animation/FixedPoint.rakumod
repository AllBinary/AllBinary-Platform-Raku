# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_FixedPoint;
my $jsf_FixedPoint__instance = Any;

class org::allbinary::animation::FixedPoint is java::lang::Object {
    has $.jf_ONE is rw = 0;

    submethod TWEAK() { $jci_FixedPoint or org::allbinary::animation::FixedPoint.jclinit; }

    method jclinit() {
        return if $jci_FixedPoint;
        $jci_FixedPoint = True;
        $jsf_FixedPoint__instance = JR.c('org::allbinary::animation::FixedPoint').new.jinit_FixedPoint_0();
    }
    method jsget_instance() is rw { $jci_FixedPoint or org::allbinary::animation::FixedPoint.jclinit; $jsf_FixedPoint__instance }

    method initFields_FixedPoint() {
        $!jf_ONE = JR.shl(1, 16);
        self;
    }

    method jinit_FixedPoint_0() {
        self.jinit_Object_0();
        self.initFields_FixedPoint();
        self;
    }
    method getInstance_0() {
        $jci_FixedPoint or org::allbinary::animation::FixedPoint.jclinit;
        return $jsf_FixedPoint__instance;
    }
    multi method toFixed_1(Num $val is copy) {
        return JR.d2i((($val * 65536.0e0)));
    }
    multi method toFixed_1(Num $val is copy) {
        return JR.d2i((JR.f32($val * JR.f32(65536.0e0))));
    }
    method mul_2($a is copy, $b is copy) {
        return JR.i32((JR.lshr((JR.i64($a * $b)), 16)));
    }
    method div_2($a is copy, $b is copy) {
        return JR.i32((JR.ldiv((JR.lshl(($a), 16)), $b)));
    }
    method toInt_1($fixed is copy) {
        return JR.shr($fixed, 16);
    }
}


JR.register('org::allbinary::animation::FixedPoint', org::allbinary::animation::FixedPoint);

