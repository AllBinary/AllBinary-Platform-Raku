# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector
use v6.d;
need JR;
need java::lang::Object;
my $jci_AxisMathVectorUtil;
my $jsf_AxisMathVectorUtil__instance = Any;

class org::allbinary::logic::math::vector::AxisMathVectorUtil is java::lang::Object {
    has $.jf_noDecimalTrigTable is rw = Any;

    submethod TWEAK() { $jci_AxisMathVectorUtil or org::allbinary::logic::math::vector::AxisMathVectorUtil.jclinit; }

    method jclinit() {
        return if $jci_AxisMathVectorUtil;
        $jci_AxisMathVectorUtil = True;
        $jsf_AxisMathVectorUtil__instance = JR.c('org::allbinary::logic::math::vector::AxisMathVectorUtil').new.jinit_AxisMathVectorUtil_0();
    }
    method jsget_instance() is rw { $jci_AxisMathVectorUtil or org::allbinary::logic::math::vector::AxisMathVectorUtil.jclinit; $jsf_AxisMathVectorUtil__instance }

    method initFields_AxisMathVectorUtil() {
        $!jf_noDecimalTrigTable = JR.c('org::allbinary::math::NoDecimalTrigTable').getInstance_0();
        self;
    }

    method jinit_AxisMathVectorUtil_0() {
        self.jinit_Object_0();
        self.initFields_AxisMathVectorUtil();
        self;
    }
    method getInstance_0() {
        $jci_AxisMathVectorUtil or org::allbinary::logic::math::vector::AxisMathVectorUtil.jclinit;
        return $jsf_AxisMathVectorUtil__instance;
    }
    method calculateX_2($magnitude is copy, $angle is copy) {
        return JR.ldiv(JR.i64($magnitude * $!jf_noDecimalTrigTable.cos_1($angle)), 10);
    }
    method calculateY_2($magnitude is copy, $angle is copy) {
        return JR.ldiv(JR.i64($magnitude * $!jf_noDecimalTrigTable.sin_1($angle)), 10);
    }
    method calculateZ_2($magnitude is copy, $otherAngle is copy) {
        return JR.ldiv(JR.i64($magnitude * $!jf_noDecimalTrigTable.sin_1($otherAngle)), 10);
    }
}


JR.register('org::allbinary::logic::math::vector::AxisMathVectorUtil', org::allbinary::logic::math::vector::AxisMathVectorUtil);

