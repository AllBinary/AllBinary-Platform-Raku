# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_VectorRotationGenerator;
my $jsf_VectorRotationGenerator__instance = Any;

class org::allbinary::animation::VectorRotationGenerator is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_vectorAnimationUtil is rw = Any;
    has $.jf_angleFactory is rw = Any;

    submethod TWEAK() { $jci_VectorRotationGenerator or org::allbinary::animation::VectorRotationGenerator.jclinit; }

    method jclinit() {
        return if $jci_VectorRotationGenerator;
        $jci_VectorRotationGenerator = True;
        $jsf_VectorRotationGenerator__instance = JR.c('org::allbinary::animation::VectorRotationGenerator').new.jinit_VectorRotationGenerator_0();
    }
    method jsget_instance() is rw { $jci_VectorRotationGenerator or org::allbinary::animation::VectorRotationGenerator.jclinit; $jsf_VectorRotationGenerator__instance }

    method initFields_VectorRotationGenerator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_vectorAnimationUtil = JR.c('org::allbinary::animation::VectorAnimationUtil').getInstance_0();
        $!jf_angleFactory = JR.c('org::allbinary::math::AngleFactory').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_VectorRotationGenerator or org::allbinary::animation::VectorRotationGenerator.jclinit;
        return $jsf_VectorRotationGenerator__instance;
    }
    method jinit_VectorRotationGenerator_0() {
        self.jinit_Object_0();
        self.initFields_VectorRotationGenerator();
        self;
    }
    method getInstance_1($vectorRotationInfo is copy) {
        return self.getInstanceFrames_4($vectorRotationInfo.getWidth_0(), $vectorRotationInfo.getHeight_0(), $vectorRotationInfo.getPoints_0(), $vectorRotationInfo.getTotalFrames_0());
    }
    method getInstanceFrames_4($width is copy, $height is copy, $points is copy, $frames is copy) {
        {
            my $totalAngle = $!jf_angleFactory.jf_TOTAL_ANGLE;
            my $angleIncrement = JR.idiv($totalAngle, $frames);
            my $pointsBasicArrayList = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1(JR.idiv($totalAngle, $angleIncrement));
            my $pointBasicArrayList = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1($points.elems);
            my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
            my $size = $points.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $pointBasicArrayList.add_1($pointFactory.createXY_2($points[$index][0], $points[$index][1]));
            }
            }
            my $index = 0;
            while (($index < $totalAngle)) {
                $pointsBasicArrayList.add_1(self.getListAtAngle_4($width, $height, $pointBasicArrayList, $!jf_angleFactory.getAt_1($index)));
                $index = JR.i32($index + $angleIncrement);
            }
            my $newPoints = $!jf_vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame_2($pointsBasicArrayList, $pointBasicArrayList.size_0());
            return $newPoints;
            CATCH { default {
                my $jcaughtN69014 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69014, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69014;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY_ARRAY;
                } else {
                    JR.throw($jcaughtN69014);
                }
            } }
        }
    }
    method getListAtAngle_4($width is copy, $height is copy, $pointBasicArrayList is copy, $angle is copy) {
        my $graphicsPipe = JR.c('org::allbinary::graphics::pipeline::BasicGraphicsPipeline').new.jinit_BasicGraphicsPipeline_1($pointBasicArrayList);
        $graphicsPipe.createMatrix_0();
        $graphicsPipe.translate_2(JR.i32(-(JR.shr($width, 1))), JR.i32(-(JR.shr($height, 1))));
        $graphicsPipe.rotateToAngle_1($angle);
        $graphicsPipe.translate_2((JR.shr($width, 1)), (JR.shr($height, 1)));
        return $graphicsPipe.getMatrix_0();
    }
}


JR.register('org::allbinary::animation::VectorRotationGenerator', org::allbinary::animation::VectorRotationGenerator);

