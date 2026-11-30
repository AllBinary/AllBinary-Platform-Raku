# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::IndexedAnimation;
my $jci_NullIndexedAnimation;

class org::allbinary::animation::NullIndexedAnimation is org::allbinary::animation::IndexedAnimation {

    submethod TWEAK() { $jci_NullIndexedAnimation or org::allbinary::animation::NullIndexedAnimation.jclinit; }

    method jclinit() {
        return if $jci_NullIndexedAnimation;
        $jci_NullIndexedAnimation = True;
        org::allbinary::animation::IndexedAnimation.jclinit;
    }

    method initFields_NullIndexedAnimation() {
        self;
    }
    method jinit_NullIndexedAnimation_1($animationBehavior is copy) {
        self.jinit_IndexedAnimation_1($animationBehavior);
        self.initFields_NullIndexedAnimation();
        self;
    }
    method getAnimationSize_0() {
        return 0;
    }
}


JR.register('org::allbinary::animation::NullIndexedAnimation', org::allbinary::animation::NullIndexedAnimation);

