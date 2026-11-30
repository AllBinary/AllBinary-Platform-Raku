# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_PGUtil;
my $jsf_PGUtil__instance = Any;

class org::allbinary::animation::PGUtil is java::lang::Object {

    submethod TWEAK() { $jci_PGUtil or org::allbinary::animation::PGUtil.jclinit; }

    method jclinit() {
        return if $jci_PGUtil;
        $jci_PGUtil = True;
        $jsf_PGUtil__instance = JR.c('org::allbinary::animation::PGUtil').new.jinit_PGUtil_0();
    }
    method jsget_instance() is rw { $jci_PGUtil or org::allbinary::animation::PGUtil.jclinit; $jsf_PGUtil__instance }

    method initFields_PGUtil() {
        self;
    }

    method jinit_PGUtil_0() {
        self.jinit_Object_0();
        self.initFields_PGUtil();
        self;
    }
    method getInstance_0() {
        $jci_PGUtil or org::allbinary::animation::PGUtil.jclinit;
        return $jsf_PGUtil__instance;
    }
    method flattenCubicBezier_12($x0 is copy, $y0 is copy, $x1 is copy, $y1 is copy, $x2 is copy, $y2 is copy, $x3 is copy, $y3 is copy, $outX is copy, $outY is copy, $count is copy, $maxPoints is copy) {
        my $fixedPoint = JR.c('org::allbinary::animation::FixedPoint').getInstance_0();
        my $steps = 10;
        {
            my $i = 1;
            loop (; ($i <= $steps); JR.inc('INT', $i, 1)) {
            my $t = $fixedPoint.div_2($fixedPoint.toFixed_1(JR.d($i)), $fixedPoint.toFixed_1($steps));
            my $mt = JR.i32($fixedPoint.jf_ONE - $t);
            my $mt3 = $fixedPoint.mul_2($fixedPoint.mul_2($mt, $mt), $mt);
            my $mt2t3 = JR.i32(3 * $fixedPoint.mul_2($fixedPoint.mul_2($mt, $mt), $t));
            my $mtt23 = JR.i32(3 * $fixedPoint.mul_2($fixedPoint.mul_2($mt, $t), $t));
            my $t3 = $fixedPoint.mul_2($fixedPoint.mul_2($t, $t), $t);
            my $x = JR.i32(JR.i32(JR.i32($fixedPoint.mul_2($mt3, $x0) + $fixedPoint.mul_2($mt2t3, $x1)) + $fixedPoint.mul_2($mtt23, $x2)) + $fixedPoint.mul_2($t3, $x3));
            my $y = JR.i32(JR.i32(JR.i32($fixedPoint.mul_2($mt3, $y0) + $fixedPoint.mul_2($mt2t3, $y1)) + $fixedPoint.mul_2($mtt23, $y2)) + $fixedPoint.mul_2($t3, $y3));
            if (($count[0] < $maxPoints)) {
                $outX[$count[0]] = $x;
                $outY[$count[0]] = $y;
                JR.inc('INT', $count[0], 1);
            }
        }
        }
    }
}


JR.register('org::allbinary::animation::PGUtil', org::allbinary::animation::PGUtil);

