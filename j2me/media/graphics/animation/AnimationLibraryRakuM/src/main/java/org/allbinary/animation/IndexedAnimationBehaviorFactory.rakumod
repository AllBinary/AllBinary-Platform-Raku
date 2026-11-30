# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationBehaviorFactory;
my $jci_IndexedAnimationBehaviorFactory;

class org::allbinary::animation::IndexedAnimationBehaviorFactory is org::allbinary::animation::AnimationBehaviorFactory {
    has $.jf_frameDelayTime is rw = 0;
    has $.jf_loopTotal is rw = 0;

    submethod TWEAK() { $jci_IndexedAnimationBehaviorFactory or org::allbinary::animation::IndexedAnimationBehaviorFactory.jclinit; }

    method jclinit() {
        return if $jci_IndexedAnimationBehaviorFactory;
        $jci_IndexedAnimationBehaviorFactory = True;
        org::allbinary::animation::AnimationBehaviorFactory.jclinit;
    }

    method initFields_IndexedAnimationBehaviorFactory() {
        self;
    }
    method jinit_IndexedAnimationBehaviorFactory_2($loopTotal is copy, $frameDelayTime is copy) {
        self.jinit_AnimationBehaviorFactory_0();
        self.initFields_IndexedAnimationBehaviorFactory();
        $!jf_loopTotal = $loopTotal;
        $!jf_frameDelayTime = $frameDelayTime;
        self;
    }
    method getOrCreateInstance_0() {
        return JR.c('org::allbinary::animation::IndexedAnimationBehavior').new.jinit_IndexedAnimationBehavior_2($!jf_loopTotal, $!jf_frameDelayTime);
    }
}


JR.register('org::allbinary::animation::IndexedAnimationBehaviorFactory', org::allbinary::animation::IndexedAnimationBehaviorFactory);

