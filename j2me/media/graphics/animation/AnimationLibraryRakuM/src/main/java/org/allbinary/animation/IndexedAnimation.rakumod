# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
need org::allbinary::animation::IndexedAnimationInterface;
my $jci_IndexedAnimation;

class org::allbinary::animation::IndexedAnimation is org::allbinary::animation::Animation does org::allbinary::animation::IndexedAnimationInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_animationBehaviorP is rw = Any;

    submethod TWEAK() { $jci_IndexedAnimation or org::allbinary::animation::IndexedAnimation.jclinit; }

    method jclinit() {
        return if $jci_IndexedAnimation;
        $jci_IndexedAnimation = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_IndexedAnimation() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_IndexedAnimation_1($animationBehavior is copy) {
        self.jinit_Animation_0();
        self.initFields_IndexedAnimation();
        $!jf_animationBehaviorP = $animationBehavior;
        self;
    }
    method getAnimationBehavior_0() {
        return $!jf_animationBehaviorP;
    }
    method reset_0() {
        $!jf_animationBehaviorP.reset_0();
        self.setFrame_1(0);
    }
    method setFrame_1($index is copy) {
    }
    method getFrame_0() {
        return 0;
    }
    method getAnimationSize_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method getSize_0() {
        return 0;
    }
    method previousFrame_0() {
    }
    method isLastFrame_0() {
        if ((self.getFrame_0() == JR.i32(self.getSize_0() - 1))) {
            return True;
        } else {
            return False;
        }
    }
    method setSequence_1($sequence is copy) {
    }
    method getSequence_0() {
        return JR.c('org::allbinary::logic::math::PrimitiveIntUtil').getArrayInstance_0();
    }
    method setState_1($indexedAnimation is copy) {
        self.setFrame_1($indexedAnimation.getFrame_0());
        self.setDx_1($indexedAnimation.getDx_0());
        self.setDy_1($indexedAnimation.getDy_0());
    }
    method getWidth_0() {
        return 0;
    }
    method getHeight_0() {
        return 0;
    }
}


JR.register('org::allbinary::animation::IndexedAnimation', org::allbinary::animation::IndexedAnimation);

