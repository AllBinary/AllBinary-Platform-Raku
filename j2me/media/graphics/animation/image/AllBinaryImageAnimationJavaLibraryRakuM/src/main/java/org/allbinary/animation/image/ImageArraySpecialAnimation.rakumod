# Generated Code Do Not Modify
# package org.allbinary.animation.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::image::ImageArrayAnimation;
need org::allbinary::animation::special::SpecialAnimationInterface;
my $jci_ImageArraySpecialAnimation;

class org::allbinary::animation::image::ImageArraySpecialAnimation is org::allbinary::animation::image::ImageArrayAnimation does org::allbinary::animation::special::SpecialAnimationInterface {
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_loopCount is rw = 0;
    has $.jf_loopCountTotal is rw = 0;

    submethod TWEAK() { $jci_ImageArraySpecialAnimation or org::allbinary::animation::image::ImageArraySpecialAnimation.jclinit; }

    method jclinit() {
        return if $jci_ImageArraySpecialAnimation;
        $jci_ImageArraySpecialAnimation = True;
        org::allbinary::animation::image::ImageArrayAnimation.jclinit;
    }

    method initFields_ImageArraySpecialAnimation() {
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(270);
        $!jf_loopCount = 0;
        $!jf_loopCountTotal = 1;
        self;
    }
    method jinit_ImageArraySpecialAnimation_2($imageArray is copy, $animationBehavior is copy) {
        self.jinit_ImageArrayAnimation_2($imageArray, $animationBehavior);
        self.initFields_ImageArraySpecialAnimation();
        self.reset_0();
        self;
    }
    method getLoopCount_0() {
        return $!jf_loopCount;
    }
    method setLastFrame_0() {
        self.jf_circularIndexUtil.setIndex_1(JR.i32(self.jf_circularIndexUtil.getSize_0() - 1));
    }
    method reset_0() {
        self.setFrame_1(JR.i32(self.getSize_0() - 1));
        $!jf_loopCount = 0;
    }
    method nextFrame_0() {
        if ((self.getFrame_0() > 0)) {
            if ($!jf_timeDelayHelper.isTime_1(JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0().jf_startTime)) {
                self.previousFrame_0();
                if ((self.getFrame_0() == 0)) {
                    JR.inc('INT', $!jf_loopCount, 1);
                }
            }
        }
    }
    method isComplete_0() {
        if ((($!jf_loopCount < $!jf_loopCountTotal) || (self.getFrame_0() != 0))) {
            return False;
        } else {
            return True;
        }
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $x = JR.i32(JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().getLastHalfWidth_0() - (JR.shr(self.getImage_1(self.jf_circularIndexUtil.getIndex_0()).getWidth_0(), 1)));
        $y = 5;
        self.org::allbinary::animation::image::ImageArrayAnimation::paintXY_3($graphics, $x, $y);
    }
}


JR.register('org::allbinary::animation::image::ImageArraySpecialAnimation', org::allbinary::animation::image::ImageArraySpecialAnimation);

