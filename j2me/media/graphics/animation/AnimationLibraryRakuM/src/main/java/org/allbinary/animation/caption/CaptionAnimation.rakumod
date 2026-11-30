# Generated Code Do Not Modify
# package org.allbinary.animation.caption
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
my $jci_CaptionAnimation;

class org::allbinary::animation::caption::CaptionAnimation is org::allbinary::animation::Animation {
    has $.jf_animationInterface is rw = Any;
    has $.jf_overlayAnimationInterface is rw = Any;
    has $.jf_captionDx is rw = 0;
    has $.jf_captionDy is rw = 0;
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_CaptionAnimation or org::allbinary::animation::caption::CaptionAnimation.jclinit; }

    method jclinit() {
        return if $jci_CaptionAnimation;
        $jci_CaptionAnimation = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_CaptionAnimation() {
        self;
    }
    method jinit_CaptionAnimation_6($animationInterface is copy, $overlayAnimationInterface is copy, $captionDx is copy, $captionDy is copy, $dx is copy, $dy is copy) {
        self.jinit_Animation_0();
        self.initFields_CaptionAnimation();
        $!jf_animationInterface = $animationInterface;
        $!jf_overlayAnimationInterface = $overlayAnimationInterface;
        $!jf_captionDx = $captionDx;
        $!jf_captionDy = $captionDy;
        $!jf_dx = $dx;
        $!jf_dy = $dy;
        self;
    }
    method nextFrame_0() {
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        $!jf_animationInterface.paintXY_3($graphics, JR.i32($x + $!jf_captionDx), JR.i32($y + $!jf_captionDy));
        $!jf_overlayAnimationInterface.paintXY_3($graphics, JR.i32(JR.i32($x + $!jf_captionDx) + $!jf_dx), JR.i32(JR.i32($y + $!jf_captionDy) + $!jf_dy));
    }
    method paintThreedXYZ_4($graphics is copy, $x is copy, $y is copy, $z is copy) {
        $!jf_animationInterface.paintThreedXYZ_4($graphics, JR.i32($x + $!jf_captionDx), JR.i32($y + $!jf_captionDy), $z);
        $!jf_overlayAnimationInterface.paintThreedXYZ_4($graphics, JR.i32(JR.i32($x + $!jf_captionDx) + $!jf_dx), JR.i32(JR.i32($y + $!jf_captionDy) + $!jf_dy), $z);
    }
}


JR.register('org::allbinary::animation::caption::CaptionAnimation', org::allbinary::animation::caption::CaptionAnimation);

