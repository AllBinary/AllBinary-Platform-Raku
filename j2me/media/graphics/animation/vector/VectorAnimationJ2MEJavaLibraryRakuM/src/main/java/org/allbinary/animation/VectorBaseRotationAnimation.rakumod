# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::RotationAnimation;
need org::allbinary::animation::VectorAnimationInterface;
my $jci_VectorBaseRotationAnimation;

class org::allbinary::animation::VectorBaseRotationAnimation is org::allbinary::animation::RotationAnimation does org::allbinary::animation::VectorAnimationInterface {
    has $.jf_currentPoints is rw = Any;

    submethod TWEAK() { $jci_VectorBaseRotationAnimation or org::allbinary::animation::VectorBaseRotationAnimation.jclinit; }

    method jclinit() {
        return if $jci_VectorBaseRotationAnimation;
        $jci_VectorBaseRotationAnimation = True;
        org::allbinary::animation::RotationAnimation.jclinit;
    }

    method initFields_VectorBaseRotationAnimation() {
        $!jf_currentPoints = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY_ARRAY;
        self;
    }
    method jinit_VectorBaseRotationAnimation_4($angleInfo is copy, $currentPoints is copy, $basicColor is copy, $animationBehavior is copy) {
        self.jinit_RotationAnimation_3($angleInfo, JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(JR.idiv(360, $angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())), $animationBehavior);
        self.initFields_VectorBaseRotationAnimation();
        self.setPoints_1($currentPoints);
        self.setBasicColorP_1($basicColor);
        self;
    }
    method getAnimationSize_0() {
        return self.getSize_0();
    }
    method getFrame_0() {
        return self.jf_circularIndexUtil.getIndex_0();
    }
    method setFrame_1($index is copy) {
        self.jf_circularIndexUtil.setIndex_1($index);
    }
    method nextFrame_0() {
        self.jf_circularIndexUtil.next_0();
    }
    method previousFrame_0() {
        self.jf_circularIndexUtil.previous_0();
    }
    method getSize_0() {
        return $!jf_currentPoints.elems;
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_basicSetColorUtil.setBasicColorP_2($graphics, self.jf_basicColor);
        {
            my $nextPointX = 0;
            my $nextPointY = 0;
            my $nextPoint = Any;
            my $point = Any;
            my $currentPointsFrame = $!jf_currentPoints[self.jf_circularIndexUtil.getIndex_0()];
            my $size = $currentPointsFrame.elems;
            my $index = JR.i32($size - 2);
            while ((JR.inc('INT', $index, -1) >= 0)) {
                $nextPoint = $currentPointsFrame[$index];
                $point = $currentPointsFrame[JR.i32($index + 1)];
                $nextPointX = $nextPoint[0];
                $nextPointY = $nextPoint[1];
                if (($nextPointX != 1000)) {
                    $graphics.drawLine_4(JR.i32($point[0] + $x), JR.i32($point[1] + $y), JR.i32($nextPointX + $x), JR.i32($nextPointY + $y));
                } else {
                    JR.inc('INT', $index, -1);
                }
            }
            CATCH { default {
                my $jcaughtN69606 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69606, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69606;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'paintVectors', $e);
                } else {
                    JR.throw($jcaughtN69606);
                }
            } }
        }
    }
    method getPoints_1($frame is copy) {
        return $!jf_currentPoints[$frame];
    }
    method setPoints_1($currentPoints is copy) {
        $!jf_currentPoints = $currentPoints;
        self.jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($!jf_currentPoints.elems);
    }
    method getBasicColorP_0() {
        return self.org::allbinary::animation::RotationAnimation::getBasicColorP_0();
    }
    method setBasicColorP_1($basicColor is copy) {
        self.org::allbinary::animation::RotationAnimation::setBasicColorP_1($basicColor);
    }
}


JR.register('org::allbinary::animation::VectorBaseRotationAnimation', org::allbinary::animation::VectorBaseRotationAnimation);

