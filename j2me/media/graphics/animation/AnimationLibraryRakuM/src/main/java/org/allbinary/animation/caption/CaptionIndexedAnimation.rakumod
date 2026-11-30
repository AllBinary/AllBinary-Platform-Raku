# Generated Code Do Not Modify
# package org.allbinary.animation.caption
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
my $jci_CaptionIndexedAnimation;

class org::allbinary::animation::caption::CaptionIndexedAnimation is org::allbinary::animation::IndexedAnimation {
    has $.jf_animationInterface is rw = Any;
    has $.jf_movieIndexedAnimationInterface is rw = Any;
    has $.jf_captionDx is rw = 0;
    has $.jf_captionDy is rw = 0;
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;
    has $.jf_time is rw = 0;
    has $.jf_END_EVENT is rw = Any;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_player is rw = Any;

    submethod TWEAK() { $jci_CaptionIndexedAnimation or org::allbinary::animation::caption::CaptionIndexedAnimation.jclinit; }

    method jclinit() {
        return if $jci_CaptionIndexedAnimation;
        $jci_CaptionIndexedAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_CaptionIndexedAnimation() {
        self;
    }
    method jinit_CaptionIndexedAnimation_9($animationInterface is copy, $movieIndexedAnimationInterface is copy, $player is copy, $captionDx is copy, $captionDy is copy, $dx is copy, $dy is copy, $time is copy, $animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_CaptionIndexedAnimation();
        $!jf_animationInterface = $animationInterface;
        $!jf_movieIndexedAnimationInterface = $movieIndexedAnimationInterface;
        $!jf_captionDx = $captionDx;
        $!jf_captionDy = $captionDy;
        $!jf_dx = $dx;
        $!jf_dy = $dy;
        $!jf_time = $time;
        $!jf_END_EVENT = JR.c('org::allbinary::logic::util::event::AllBinaryEventObject').new.jinit_AllBinaryEventObject_1(self);
        my $timePerFrame = JR.idiv($!jf_time, self.getSize_0());
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1($timePerFrame);
        $!jf_player = $player;
        $!jf_player.start_0();
        self;
    }
    method nextFrame_0() {
        if ($!jf_timeDelayHelper.isTime_1(JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0().jf_startTime)) {
            $!jf_movieIndexedAnimationInterface.nextFrame_0();
        }
        if (self.isLastFrame_0()) {
            JR.c('org::allbinary::animation::AnimationEventHandler').getInstance_0().fireEvent_1($!jf_END_EVENT);
        }
    }
    method isLastFrame_0() {
        if ((JR.same($!jf_movieIndexedAnimationInterface.getFrame_0(), JR.i32(self.getSize_0() - 1)))) {
            return True;
        } else {
            return False;
        }
    }
    method previousFrame_0() {
        $!jf_movieIndexedAnimationInterface.previousFrame_0();
    }
    method setFrame_1($index is copy) {
        $!jf_movieIndexedAnimationInterface.setFrame_1($index);
    }
    method getFrame_0() {
        return $!jf_movieIndexedAnimationInterface.getFrame_0();
    }
    method getSize_0() {
        return $!jf_movieIndexedAnimationInterface.getSize_0();
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_animationInterface.paintXY_3($graphics, JR.i32($x + $!jf_captionDx), JR.i32($y + $!jf_captionDy));
        $!jf_movieIndexedAnimationInterface.paintXY_3($graphics, JR.i32(JR.i32($x + $!jf_captionDx) + $!jf_dx), JR.i32(JR.i32($y + $!jf_captionDy) + $!jf_dy));
    }
    method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
        $!jf_animationInterface.paintThreedXYZ_4($graphics, JR.i32($x + $!jf_captionDx), JR.i32($y + $!jf_captionDy), $z);
        $!jf_movieIndexedAnimationInterface.paintThreedXYZ_4($graphics, JR.i32(JR.i32($x + $!jf_captionDx) + $!jf_dx), JR.i32(JR.i32($y + $!jf_captionDy) + $!jf_dy), $z);
    }
}


JR.register('org::allbinary::animation::caption::CaptionIndexedAnimation', org::allbinary::animation::caption::CaptionIndexedAnimation);

