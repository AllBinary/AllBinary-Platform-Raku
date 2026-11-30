# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::NullIndexedAnimation;
my $jci_NullIndexedAnimationInner;

class org::allbinary::animation::NullIndexedAnimationInner is org::allbinary::animation::NullIndexedAnimation {

    submethod TWEAK() { $jci_NullIndexedAnimationInner or org::allbinary::animation::NullIndexedAnimationInner.jclinit; }

    method jclinit() {
        return if $jci_NullIndexedAnimationInner;
        $jci_NullIndexedAnimationInner = True;
        org::allbinary::animation::NullIndexedAnimation.jclinit;
    }

    method initFields_NullIndexedAnimationInner() {
        self;
    }
    method jinit_NullIndexedAnimationInner_0() {
        self.jinit_NullIndexedAnimation_1(JR.c('org::allbinary::animation::IndexedAnimationBehavior').new.jinit_IndexedAnimationBehavior_2(1, 250));
        self.initFields_NullIndexedAnimationInner();
        self;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
    }
}


JR.register('org::allbinary::animation::NullIndexedAnimationInner', org::allbinary::animation::NullIndexedAnimationInner);

