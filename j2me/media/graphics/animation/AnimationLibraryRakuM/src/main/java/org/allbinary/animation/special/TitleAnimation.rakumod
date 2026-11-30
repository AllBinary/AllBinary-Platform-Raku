# Generated Code Do Not Modify
# package org.allbinary.animation.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::special::SpecialAnimation;
my $jci_TitleAnimation;

class org::allbinary::animation::special::TitleAnimation is org::allbinary::animation::special::SpecialAnimation {
    has $.jf_systemWrapper is rw = Any;
    has $.jf_deltaX is rw = 0e0;
    has $.jf_deltaY is rw = 0e0;
    has $.jf_deltaZ is rw = 0e0;
    has $.jf_basicColorArray is rw = Any;
    has $.jf_dxArray is rw = Any;
    has $.jf_dyArray is rw = Any;
    has $.jf_widthP is rw = 0;
    has $.jf_animationInterfaceArray is rw = Any;
    has $.jf_sizeP is rw = 0;
    has $.jf_y is rw = 0;
    has $.jf_lastFrameStartTime is rw = 0;
    has $.jf_displayInfoSingleton is rw = Any;
    has $.jf_CLEAR_COLOR is rw = Any;

    submethod TWEAK() { $jci_TitleAnimation or org::allbinary::animation::special::TitleAnimation.jclinit; }

    method jclinit() {
        return if $jci_TitleAnimation;
        $jci_TitleAnimation = True;
        org::allbinary::animation::special::SpecialAnimation.jclinit;
    }

    method initFields_TitleAnimation() {
        $!jf_systemWrapper = JR.c('org::allbinary::logic::ABSystemWrapper').getInstance_0();
        $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_CLEAR_COLOR = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_CLEAR_COLOR;
        self;
    }
    method createAnimation_6($animationInterfaceArray is copy, $basicColorArray is copy, $dxArray is copy, $dyArray is copy, $y is copy, $width is copy) {
        $jci_TitleAnimation or org::allbinary::animation::special::TitleAnimation.jclinit;
        return JR.c('org::allbinary::animation::special::TitleAnimation').new.jinit_TitleAnimation_7($animationInterfaceArray, $basicColorArray, $dxArray, $dyArray, $y, $width, JR.c('org::allbinary::animation::IndexedAnimationBehavior').new.jinit_IndexedAnimationBehavior_2(1, 250));
    }
    method jinit_TitleAnimation_7($animationInterfaceArray is copy, $basicColorArray is copy, $dxArray is copy, $dyArray is copy, $y is copy, $width is copy, $animationBehavior is copy) {
        self.jinit_SpecialAnimation_1($animationBehavior);
        self.initFields_TitleAnimation();
        $!jf_lastFrameStartTime = $!jf_systemWrapper.currentTimeMillis_0();
        $!jf_animationInterfaceArray = $animationInterfaceArray;
        $!jf_sizeP = $!jf_animationInterfaceArray.elems;
        $!jf_basicColorArray = $basicColorArray;
        $!jf_dxArray = $dxArray;
        $!jf_dyArray = $dyArray;
        $!jf_y = $y;
        $!jf_widthP = $width;
        self.reset_0();
        self;
    }
    method nextFrame_0() {
        my $currentTime = $!jf_systemWrapper.currentTimeMillis_0();
        my $totalTimeElapsed = JR.i64($currentTime - $!jf_lastFrameStartTime);
        my $indexedAnimationBehavior = self.getAnimationBehavior_0();
        if (($totalTimeElapsed > $indexedAnimationBehavior.jf_frameDelayTime)) {
            self.previousFrame_0();
            $!jf_lastFrameStartTime = $currentTime;
        }
        if ((JR.same($!jf_animationInterfaceArray[0].getFrame_0(), 0))) {
            JR.inc('INT', $indexedAnimationBehavior.jf_loopIndex, 1);
        }
    }
    method isComplete_0() {
        my $indexedAnimationBehavior = self.getAnimationBehavior_0();
        if (((($indexedAnimationBehavior.jf_loopTotal == JR.i32(-1)) || ($indexedAnimationBehavior.jf_loopIndex < $indexedAnimationBehavior.jf_loopTotal)) || (self.getFrame_0() != 0))) {
            return False;
        } else {
            return True;
        }
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method getSize_0() {
        return $!jf_animationInterfaceArray[0].getSize_0();
    }
    method getFrame_0() {
        return $!jf_animationInterfaceArray[0].getFrame_0();
    }
    method setFrame_1($frame is copy) {
        {
            my $index = 0;
            loop (; ($index < $!jf_sizeP); JR.inc('INT', $index, 1)) {
            $!jf_animationInterfaceArray[$index].setFrame_1($frame);
        }
        }
    }
    method setLastFrame_0() {
        self.setFrame_1(JR.i32(self.getSize_0() - 1));
    }
    method reset_0() {
        self.setLastFrame_0();
        my $indexedAnimationBehavior = (self.getAnimationBehavior_0());
        $indexedAnimationBehavior.reset_0();
    }
    method previousFrame_0() {
        {
            my $index = 0;
            loop (; ($index < $!jf_sizeP); JR.inc('INT', $index, 1)) {
            $!jf_animationInterfaceArray[$index].previousFrame_0();
        }
        }
    }
    method paintFrameXY_4($graphics is copy, $frame is copy, $x is copy, $y is copy) {
        self.setFrame_1($frame);
        self.paintXY_3($graphics, $x, $y);
    }
    method paintXY_3($graphics is copy, $ax is copy, $ay is copy) {
        my $x = 0;
        if (($!jf_widthP != JR.c('java::lang::Integer').jsget_MIN_VALUE)) {
            $x = (JR.idiv((JR.i32($!jf_displayInfoSingleton.getLastWidth_0() - $!jf_widthP)), 2));
        }
        my $deltaX = 0;
        my $deltaY = 0;
        {
            my $index = 0;
            loop (; ($index < $!jf_sizeP); JR.inc('INT', $index, 1)) {
            $deltaX = JR.i32($!jf_dxArray[$index] + $x);
            $deltaY = JR.i32($!jf_dyArray[$index] + $!jf_y);
            if ((!JR.same($!jf_basicColorArray[$index], $!jf_CLEAR_COLOR))) {
                self.jf_basicSetColorUtil.setBasicColorP_2($graphics, $!jf_basicColorArray[$index]);
            }
            $!jf_animationInterfaceArray[$index].paintXY_3($graphics, $deltaX, $deltaY);
        }
        }
    }
}


JR.register('org::allbinary::animation::special::TitleAnimation', org::allbinary::animation::special::TitleAnimation);

