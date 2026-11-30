# Generated Code Do Not Modify
# package org.allbinary.animation.text
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::text::CustomTextAnimation;
my $jci_AdjustCustomTextAnimation;

class org::allbinary::animation::text::AdjustCustomTextAnimation is org::allbinary::animation::text::CustomTextAnimation {
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AdjustCustomTextAnimation or org::allbinary::animation::text::AdjustCustomTextAnimation.jclinit; }

    method jclinit() {
        return if $jci_AdjustCustomTextAnimation;
        $jci_AdjustCustomTextAnimation = True;
        org::allbinary::animation::text::CustomTextAnimation.jclinit;
    }

    method initFields_AdjustCustomTextAnimation() {
        self;
    }
    method jinit_AdjustCustomTextAnimation_5($text is copy, $fontSize is copy, $dx is copy, $dy is copy, $animationBehavior is copy) {
        self.jinit_CustomTextAnimation_3($text, $fontSize, $animationBehavior);
        self.initFields_AdjustCustomTextAnimation();
        $!jf_dx = $dx;
        $!jf_dy = $dy;
        self;
    }
    method getDx_0() {
        return $!jf_dx;
    }
    method setDx_1($dx is copy) {
        $!jf_dx = $dx;
    }
    method getDy_0() {
        return $!jf_dy;
    }
    method setDy_1($dy is copy) {
        $!jf_dy = $dy;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.org::allbinary::animation::text::CustomTextAnimation::paintXY_3($graphics, JR.i32($x + $!jf_dx), JR.i32($y + $!jf_dy));
    }
}


JR.register('org::allbinary::animation::text::AdjustCustomTextAnimation', org::allbinary::animation::text::AdjustCustomTextAnimation);

