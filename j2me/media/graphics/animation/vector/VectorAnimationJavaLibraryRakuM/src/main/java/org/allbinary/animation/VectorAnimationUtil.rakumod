# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_VectorAnimationUtil;
my $jsf_VectorAnimationUtil__instance = Any;

class org::allbinary::animation::VectorAnimationUtil is java::lang::Object {

    submethod TWEAK() { $jci_VectorAnimationUtil or org::allbinary::animation::VectorAnimationUtil.jclinit; }

    method jclinit() {
        return if $jci_VectorAnimationUtil;
        $jci_VectorAnimationUtil = True;
        $jsf_VectorAnimationUtil__instance = JR.c('org::allbinary::animation::VectorAnimationUtil').new.jinit_VectorAnimationUtil_0();
    }
    method jsget_instance() is rw { $jci_VectorAnimationUtil or org::allbinary::animation::VectorAnimationUtil.jclinit; $jsf_VectorAnimationUtil__instance }

    method initFields_VectorAnimationUtil() {
        self;
    }
    method getInstance_0() {
        $jci_VectorAnimationUtil or org::allbinary::animation::VectorAnimationUtil.jclinit;
        return $jsf_VectorAnimationUtil__instance;
    }
    method jinit_VectorAnimationUtil_0() {
        self.jinit_Object_0();
        self.initFields_VectorAnimationUtil();
        self;
    }
    method toAnimationArrayFromListOfPointListWithPointsPerFrame_2($vector is copy, $pointsPerFrame is copy) {
        my $size = $vector.size_0();
        my $points = JR.newArray3($size, $pointsPerFrame, 2, 0);
        my $nextBasicArrayList = Any;
        my $framePoints = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $nextBasicArrayList = $vector.jf_objectArray[$index];
            $framePoints = self.toFrameArrayFromPointBasicArrayList_1($nextBasicArrayList);
            {
                my $pointIndex = 0;
                loop (; ($pointIndex < $framePoints.elems); JR.inc('INT', $pointIndex, 1)) {
                $points[$index][$pointIndex][0] = $framePoints[$pointIndex][0];
                $points[$index][$pointIndex][1] = $framePoints[$pointIndex][1];
            }
            }
        }
        }
        return $points;
    }
    method toAnimationArrayFromListOfPointList_1($vector is copy) {
        my $size = $vector.size_0();
        my $points = JR.newArray3($size, 0, 0, 0);
        my $nextBasicArrayList = Any;
        my $framePoints = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $nextBasicArrayList = $vector.jf_objectArray[$index];
            $framePoints = self.toFrameArrayFromPointBasicArrayList_1($nextBasicArrayList);
            $points[$index] = JR.newArray2($framePoints.elems, 2, 0);
            {
                my $pointIndex = 0;
                loop (; ($pointIndex < $framePoints.elems); JR.inc('INT', $pointIndex, 1)) {
                $points[$index][$pointIndex][0] = $framePoints[$pointIndex][0];
                $points[$index][$pointIndex][1] = $framePoints[$pointIndex][1];
            }
            }
        }
        }
        return $points;
    }
    method toFrameArrayFromPointBasicArrayList_1($list is copy) {
        my $points = JR.newArray2($list.size_0(), 2, 0);
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $nextPoint = $list.jf_objectArray[$index];
            $points[$index][0] = $nextPoint.getX_0();
            $points[$index][1] = $nextPoint.getY_0();
        }
        }
        return $points;
    }
}


JR.register('org::allbinary::animation::VectorAnimationUtil', org::allbinary::animation::VectorAnimationUtil);

