# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_VectorExplosionGenerator;
my $jsf_VectorExplosionGenerator__instance = Any;

class org::allbinary::animation::VectorExplosionGenerator is java::lang::Object {
    has $.jf_RANDOM is rw = Any;
    has $.jf_ROTATION is rw = Any;
    has $.jf_vectorAnimationUtil is rw = Any;
    has $.jf_randomRotationFactory is rw = Any;

    submethod TWEAK() { $jci_VectorExplosionGenerator or org::allbinary::animation::VectorExplosionGenerator.jclinit; }

    method jclinit() {
        return if $jci_VectorExplosionGenerator;
        $jci_VectorExplosionGenerator = True;
        $jsf_VectorExplosionGenerator__instance = JR.c('org::allbinary::animation::VectorExplosionGenerator').new.jinit_VectorExplosionGenerator_0();
    }
    method jsget_instance() is rw { $jci_VectorExplosionGenerator or org::allbinary::animation::VectorExplosionGenerator.jclinit; $jsf_VectorExplosionGenerator__instance }

    method initFields_VectorExplosionGenerator() {
        $!jf_RANDOM = JR.c('org::allbinary::animation::VectorExplosionType').new.jinit_VectorExplosionType_0();
        $!jf_ROTATION = JR.c('org::allbinary::animation::VectorExplosionType').new.jinit_VectorExplosionType_0();
        $!jf_vectorAnimationUtil = JR.c('org::allbinary::animation::VectorAnimationUtil').getInstance_0();
        $!jf_randomRotationFactory = JR.c('org::allbinary::graphics::pipeline::RandomRotationFactory').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_VectorExplosionGenerator or org::allbinary::animation::VectorExplosionGenerator.jclinit;
        return $jsf_VectorExplosionGenerator__instance;
    }
    method jinit_VectorExplosionGenerator_0() {
        self.jinit_Object_0();
        self.initFields_VectorExplosionGenerator();
        self;
    }
    method createList_3($list is copy, $howMuch is copy, $type is copy) {
        my $point = Any;
        my $size = $list.size_0();
        my $points = JR.newArray2($size, 2, 0);
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $point = $list.jf_objectArray[$index];
            $points[$index][0] = $point.getX_0();
            $points[$index][1] = $point.getY_0();
        }
        }
        return self.createListFromPoints_4($list, $points, $howMuch, $type);
    }
    method getInstance_3($points is copy, $howMuch is copy, $type is copy) {
        my $pointsBasicArrayList = self.getInstanceStartFrame_4($points, $howMuch, $type, True);
        my $tempBasicArrayList = $pointsBasicArrayList.jf_objectArray[0];
        my $newPoints = $!jf_vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame_2($pointsBasicArrayList, $tempBasicArrayList.size_0());
        return $newPoints;
    }
    method getInstanceStartFrame_4($points is copy, $howMuch is copy, $type is copy, $startFrame is copy) {
        {
            my $pointsBasicArrayList = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1($howMuch);
            $pointsBasicArrayList.add_1(self.createPointsBasicArrayList_1($points));
            my $frameIndex = 0;
            my $tempBasicArrayList = Any;
            my $pointBasicArrayList = Any;
            while (($frameIndex < $howMuch)) {
                $tempBasicArrayList = $pointsBasicArrayList.jf_objectArray[$frameIndex];
                $pointBasicArrayList = self.createListFromPoints_4($tempBasicArrayList, $points, $howMuch, $type);
                $pointsBasicArrayList.add_1($pointBasicArrayList);
                JR.inc('INT', $frameIndex, 1);
            }
            if ((!$startFrame)) {
                $pointsBasicArrayList.removeAt_1(0);
            }
            return $pointsBasicArrayList;
            CATCH { default {
                my $jcaughtN68189 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68189, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68189;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN68189);
                }
            } }
        }
    }
    method createListFromPoints_4($tempBasicArrayList is copy, $points is copy, $howMuch is copy, $type is copy) {
        my $index = 0;
        my $pointBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $sectionBasicArrayList = Any;
        while (($index < $points.elems)) {
            $sectionBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            while ((!JR.same($points[$index][0], 1000))) {
                $sectionBasicArrayList.add_1($tempBasicArrayList.jf_objectArray[$index]);
                JR.inc('INT', $index, 1);
                if (($index >= $points.elems)) {
                    last;
                }
            }
            $sectionBasicArrayList = JR.c('org::allbinary::graphics::pipeline::RandomTranslation').getInstance_2($sectionBasicArrayList, $howMuch);
            if ((JR.same($type, $!jf_ROTATION))) {
                $sectionBasicArrayList = $!jf_randomRotationFactory.getInstanceList_2($sectionBasicArrayList, $howMuch);
            }
            my $size = $sectionBasicArrayList.size_0();
            {
                my $index2 = 0;
                loop (; ($index2 < $size); JR.inc('INT', $index2, 1)) {
                $pointBasicArrayList.add_1($sectionBasicArrayList.jf_objectArray[$index2]);
            }
            }
            if (($index >= $points.elems)) {
                last;
            } elsif ((JR.same($points[$index][0], 1000))) {
                $pointBasicArrayList.add_1($tempBasicArrayList.jf_objectArray[$index]);
                JR.inc('INT', $index, 1);
            }
        }
        return $pointBasicArrayList;
    }
    method createPointsBasicArrayList_1($points is copy) {
        if (($points.elems == 0)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Points Provided'));
        }
        my $firstPointBasicArrayList = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1($points.elems);
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        {
            my $index = 0;
            loop (; ($index < $points.elems); JR.inc('INT', $index, 1)) {
            $firstPointBasicArrayList.add_1($pointFactory.createXY_2($points[$index][0], $points[$index][1]));
        }
        }
        return $firstPointBasicArrayList;
    }
}


JR.register('org::allbinary::animation::VectorExplosionGenerator', org::allbinary::animation::VectorExplosionGenerator);

