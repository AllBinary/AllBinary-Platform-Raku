# Generated Code Do Not Modify
# package org.allbinary.vector
use v6.d;
need JR;
need java::lang::Object;
my $jci_PointsUtil;
my $jsf_PointsUtil__instance = Any;

class org::allbinary::vector::PointsUtil is java::lang::Object {

    submethod TWEAK() { $jci_PointsUtil or org::allbinary::vector::PointsUtil.jclinit; }

    method jclinit() {
        return if $jci_PointsUtil;
        $jci_PointsUtil = True;
        $jsf_PointsUtil__instance = JR.c('org::allbinary::vector::PointsUtil').new.jinit_PointsUtil_0();
    }
    method jsget_instance() is rw { $jci_PointsUtil or org::allbinary::vector::PointsUtil.jclinit; $jsf_PointsUtil__instance }

    method initFields_PointsUtil() {
        self;
    }

    method jinit_PointsUtil_0() {
        self.jinit_Object_0();
        self.initFields_PointsUtil();
        self;
    }
    method getInstance_0() {
        $jci_PointsUtil or org::allbinary::vector::PointsUtil.jclinit;
        return $jsf_PointsUtil__instance;
    }
    method adjustXY_3($points is copy, $x is copy, $y is copy) {
        my $size = $points.elems;
        my $newPoints = JR.newArray3($size, 0, 0, 0);
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $size2 = $points[$index].elems;
            $newPoints[$index] = JR.newArray2($size2, 2, 0);
            {
                my $index2 = 0;
                loop (; ($index2 < $size2); JR.inc('INT', $index2, 1)) {
                if ((!JR.same($points[$index][$index2][0], 1000))) {
                    $newPoints[$index][$index2][0] = JR.arith('PLUS', $points[$index][$index2][0], $x);
                    $newPoints[$index][$index2][1] = JR.arith('PLUS', $points[$index][$index2][1], $y);
                } else {
                    $newPoints[$index][$index2][0] = 1000;
                    $newPoints[$index][$index2][1] = 1000;
                }
            }
            }
        }
        }
        return $newPoints;
    }
    method adjust_2($points is copy, $both is copy) {
        return self.adjust_3($points, $both, $both);
    }
    method adjust_3($points is copy, $x is copy, $y is copy) {
        my $newPoints = JR.newArray2($points.elems, 2, 0);
        {
            my $index2 = 0;
            loop (; ($index2 < $points.elems); JR.inc('INT', $index2, 1)) {
            if ((!JR.same($points[$index2][0], 1000))) {
                $newPoints[$index2][0] = JR.arith('PLUS', $points[$index2][0], $x);
                $newPoints[$index2][1] = JR.arith('PLUS', $points[$index2][1], $y);
            } else {
                $newPoints[$index2][0] = 1000;
                $newPoints[$index2][1] = 1000;
            }
        }
        }
        return $newPoints;
    }
}


JR.register('org::allbinary::vector::PointsUtil', org::allbinary::vector::PointsUtil);

