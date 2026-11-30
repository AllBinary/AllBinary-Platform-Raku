# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_DistanceUtil;
my $jsf_DistanceUtil__instance = Any;

class org::allbinary::math::DistanceUtil is java::lang::Object {
    has $.jf_mathUtil is rw = Any;

    submethod TWEAK() { $jci_DistanceUtil or org::allbinary::math::DistanceUtil.jclinit; }

    method jclinit() {
        return if $jci_DistanceUtil;
        $jci_DistanceUtil = True;
        $jsf_DistanceUtil__instance = JR.c('org::allbinary::math::DistanceUtil').new.jinit_DistanceUtil_0();
    }
    method jsget_instance() is rw { $jci_DistanceUtil or org::allbinary::math::DistanceUtil.jclinit; $jsf_DistanceUtil__instance }

    method initFields_DistanceUtil() {
        $!jf_mathUtil = JR.c('org::allbinary::logic::math::MathUtil').getInstance_0();
        self;
    }

    method jinit_DistanceUtil_0() {
        self.jinit_Object_0();
        self.initFields_DistanceUtil();
        self;
    }
    method getInstance_0() {
        $jci_DistanceUtil or org::allbinary::math::DistanceUtil.jclinit;
        return $jsf_DistanceUtil__instance;
    }
    method getDistance_4($x1 is copy, $y1 is copy, $x2 is copy, $y2 is copy) {
        my $dx = JR.i32($x1 - $x2);
        my $dy = JR.i32($y1 - $y2);
        return $!jf_mathUtil.sqrt_1(JR.i32((JR.i32($dx * $dx)) + (JR.i32($dy * $dy))));
    }
}


JR.register('org::allbinary::math::DistanceUtil', org::allbinary::math::DistanceUtil);

