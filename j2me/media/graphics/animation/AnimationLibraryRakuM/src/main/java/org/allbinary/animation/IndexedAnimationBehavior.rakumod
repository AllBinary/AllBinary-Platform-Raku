# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::AnimationBehavior;
my $jci_IndexedAnimationBehavior;

class org::allbinary::animation::IndexedAnimationBehavior is org::allbinary::animation::AnimationBehavior {
    has $.jf_frameDelayTime is rw = 0;
    has $.jf_loopTotal is rw = 0;
    has $.jf_elapsedTime is rw = 0;
    has $.jf_loopIndex is rw = 0;

    submethod TWEAK() { $jci_IndexedAnimationBehavior or org::allbinary::animation::IndexedAnimationBehavior.jclinit; }

    method jclinit() {
        return if $jci_IndexedAnimationBehavior;
        $jci_IndexedAnimationBehavior = True;
        org::allbinary::animation::AnimationBehavior.jclinit;
    }

    method initFields_IndexedAnimationBehavior() {
        self;
    }
    method jinit_IndexedAnimationBehavior_2($loopTotal is copy, $frameDelayTime is copy) {
        self.jinit_AnimationBehavior_0();
        self.initFields_IndexedAnimationBehavior();
        $!jf_loopTotal = $loopTotal;
        $!jf_frameDelayTime = $frameDelayTime;
        self;
    }
    method reset_0() {
        $!jf_loopIndex = 0;
    }
}


JR.register('org::allbinary::animation::IndexedAnimationBehavior', org::allbinary::animation::IndexedAnimationBehavior);

