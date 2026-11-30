# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_RectangleCollisionPointUtil;

class org::allbinary::math::RectangleCollisionPointUtil is java::lang::Object {

    submethod TWEAK() { $jci_RectangleCollisionPointUtil or org::allbinary::math::RectangleCollisionPointUtil.jclinit; }

    method jclinit() {
        return if $jci_RectangleCollisionPointUtil;
        $jci_RectangleCollisionPointUtil = True;
    }

    method initFields_RectangleCollisionPointUtil() {
        self;
    }
    method jinit_RectangleCollisionPointUtil_0() {
        self.jinit_Object_0();
        self.initFields_RectangleCollisionPointUtil();
        self;
    }
    method allPointsInside_5($rectX1 is copy, $rectY1 is copy, $rectX2 is copy, $rectY2 is copy, $list is copy) {
        $jci_RectangleCollisionPointUtil or org::allbinary::math::RectangleCollisionPointUtil.jclinit;
        my $rectangleCollisionUtil = JR.c('org::allbinary::math::RectangleCollisionUtil').getInstance_0();
        my $point = Any;
        {
            my $index = $list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $point = $list.jf_objectArray[$index];
            if ((!$rectangleCollisionUtil.isInside_6($rectX1, $rectY1, $rectX2, $rectY2, $point.getX_0(), $point.getY_0()))) {
                return False;
            }
        }
        }
        return True;
    }
    method allPointsInsideCell_7($rectX1 is copy, $rectY1 is copy, $rectX2 is copy, $rectY2 is copy, $list is copy, $xCellSize is copy, $yCellSize is copy) {
        $jci_RectangleCollisionPointUtil or org::allbinary::math::RectangleCollisionPointUtil.jclinit;
        my $rectangleCollisionUtil = JR.c('org::allbinary::math::RectangleCollisionUtil').getInstance_0();
        my $point = Any;
        {
            my $index = $list.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $point = $list.jf_objectArray[$index];
            if ((!$rectangleCollisionUtil.isInside_6($rectX1, $rectY1, $rectX2, $rectY2, JR.i32($point.getX_0() * $xCellSize), JR.i32($point.getY_0() * $yCellSize)))) {
                return False;
            }
        }
        }
        return True;
    }
}


JR.register('org::allbinary::math::RectangleCollisionPointUtil', org::allbinary::math::RectangleCollisionPointUtil);

