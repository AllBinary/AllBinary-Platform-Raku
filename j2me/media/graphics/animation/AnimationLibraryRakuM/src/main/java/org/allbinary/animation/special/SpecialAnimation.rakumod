# Generated Code Do Not Modify
# package org.allbinary.animation.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
need org::allbinary::animation::special::SpecialAnimationInterface;
my $jci_SpecialAnimation;
my $jsf_SpecialAnimation__NULL_SPECIAL_ANIMATION = Any;

class org::allbinary::animation::special::SpecialAnimation is org::allbinary::animation::IndexedAnimation does org::allbinary::animation::special::SpecialAnimationInterface {

    submethod TWEAK() { $jci_SpecialAnimation or org::allbinary::animation::special::SpecialAnimation.jclinit; }

    method jclinit() {
        return if $jci_SpecialAnimation;
        $jci_SpecialAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
        $jsf_SpecialAnimation__NULL_SPECIAL_ANIMATION = JR.c('org::allbinary::animation::special::SpecialAnimation').new.jinit_SpecialAnimation_1(JR.c('org::allbinary::animation::IndexedAnimationBehavior').new.jinit_IndexedAnimationBehavior_2(1, 250));
    }
    method jsget_NULL_SPECIAL_ANIMATION() is rw { $jci_SpecialAnimation or org::allbinary::animation::special::SpecialAnimation.jclinit; $jsf_SpecialAnimation__NULL_SPECIAL_ANIMATION }

    method initFields_SpecialAnimation() {
        self;
    }
    method getInstance_0() {
        $jci_SpecialAnimation or org::allbinary::animation::special::SpecialAnimation.jclinit;
        return $jsf_SpecialAnimation__NULL_SPECIAL_ANIMATION;
    }
    method jinit_SpecialAnimation_1($animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_SpecialAnimation();
        self;
    }
    method nextFrame_0() {
        my $indexedAnimationBehavior = (self.jf_animationBehaviorP);
        JR.inc('INT', $indexedAnimationBehavior.jf_loopIndex, 1);
    }
    method setLastFrame_0() {
    }
    method isComplete_0() {
        return False;
    }
    method open_0() {
    }
    method close_0() {
    }
    method process_0() {
    }
}


JR.register('org::allbinary::animation::special::SpecialAnimation', org::allbinary::animation::special::SpecialAnimation);

