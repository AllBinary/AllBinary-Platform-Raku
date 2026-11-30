# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
need org::allbinary::animation::VectorAnimationInterface;
my $jci_VectorAnimation;

class org::allbinary::animation::VectorAnimation is org::allbinary::animation::IndexedAnimation does org::allbinary::animation::VectorAnimationInterface {
    has $.jf_currentPoints is rw = Any;
    has $.jf_circularIndexUtil is rw = Any;

    submethod TWEAK() { $jci_VectorAnimation or org::allbinary::animation::VectorAnimation.jclinit; }

    method jclinit() {
        return if $jci_VectorAnimation;
        $jci_VectorAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_VectorAnimation() {
        $!jf_currentPoints = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY_ARRAY;
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(0);
        self;
    }
    method createVectorAnimation_3($currentPoints2 is copy, $basicColor is copy, $animationBehavior is copy) {
        $jci_VectorAnimation or org::allbinary::animation::VectorAnimation.jclinit;
        my $currentPoints = JR.newArray3(1, $currentPoints2.elems, 2, 0);
        my $size = $currentPoints2.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $currentPoints[0][$index][0] = $currentPoints2[$index][0];
            $currentPoints[0][$index][1] = $currentPoints2[$index][1];
        }
        }
        return JR.c('org::allbinary::animation::VectorAnimation').new.jinit_VectorAnimation_3($currentPoints, $basicColor, $animationBehavior);
    }
    method jinit_VectorAnimation_3($currentPoints is copy, $basicColor is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_VectorAnimation();
        self.setPoints_1($currentPoints);
        self.setBasicColorP_1($basicColor);
        self;
    }
    method setBasicColorP_1($basicColor is copy) {
        my $changed = False;
        if (((!(self.getBasicColorP_0()).defined) || (self.getBasicColorP_0().intValue_0() != $basicColor.intValue_0()))) {
            $changed = True;
        }
        self.org::allbinary::animation::IndexedAnimation::setBasicColorP_1($basicColor);
        if ($changed) {
            self.updateModifiers_0();
        }
    }
    method changeBasicColor_1($basicColor is copy) {
        my $changed = False;
        if (((!(self.getChangeBasicColor_0()).defined) || (self.getChangeBasicColor_0().intValue_0() != $basicColor.intValue_0()))) {
            $changed = True;
        }
        self.org::allbinary::animation::IndexedAnimation::changeBasicColor_1($basicColor);
        if ($changed) {
            self.updateModifiers_0();
        }
    }
    method setAlpha_1($alpha is copy) {
        my $changed = False;
        if ((!JR.same(self.jf_alphaP, $alpha))) {
            $changed = True;
        }
        self.org::allbinary::animation::IndexedAnimation::setAlpha_1($alpha);
        if ($changed) {
            self.updateModifiers_0();
        }
    }
    method setScale_2($scaleX is copy, $scaleY is copy) {
    }
    method setMaxScale_2($maxScaleX is copy, $maxScaleY is copy) {
    }
    method updateModifiers_0() {
    }
    method getAnimationSize_0() {
        return self.getSize_0();
    }
    method getSize_0() {
        return $!jf_currentPoints.elems;
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method nextFrame_0() {
        $!jf_circularIndexUtil.next_0();
    }
    method previousFrame_0() {
        $!jf_circularIndexUtil.previous_0();
    }
    method paintVectors_3($graphics is copy, $x is copy, $y is copy) {
        {
            my $nextPointX = 0;
            my $nextPointY = 0;
            my $nextPoint = Any;
            my $point = Any;
            my $currentPointsFrame = $!jf_currentPoints[$!jf_circularIndexUtil.getIndex_0()];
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
                my $jcaughtN71067 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71067, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71067;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'paintVectors', $e);
                } else {
                    JR.throw($jcaughtN71067);
                }
            } }
        }
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_basicSetColorUtil.setBasicColorP_2($graphics, self.jf_basicColor);
        self.paintVectors_3($graphics, $x, $y);
    }
    method getFrame_0() {
        return $!jf_circularIndexUtil.getIndex_0();
    }
    method setFrame_1($index is copy) {
        $!jf_circularIndexUtil.setIndex_1($index);
    }
    method getPoints_1($frame is copy) {
        return $!jf_currentPoints[$frame];
    }
    method setPoints_1($currentPoints is copy) {
        $!jf_currentPoints = $currentPoints;
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($currentPoints.elems);
    }
    method getBasicColorP_0() {
        return self.org::allbinary::animation::IndexedAnimation::getBasicColorP_0();
    }
}


JR.register('org::allbinary::animation::VectorAnimation', org::allbinary::animation::VectorAnimation);

