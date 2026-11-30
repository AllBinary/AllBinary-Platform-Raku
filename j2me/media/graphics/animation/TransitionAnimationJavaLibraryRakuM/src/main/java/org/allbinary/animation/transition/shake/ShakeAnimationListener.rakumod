# Generated Code Do Not Modify
# package org.allbinary.animation.transition.shake
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShakeAnimationListener;

class org::allbinary::animation::transition::shake::ShakeAnimationListener is java::lang::Object {

    submethod TWEAK() { $jci_ShakeAnimationListener or org::allbinary::animation::transition::shake::ShakeAnimationListener.jclinit; }

    method jclinit() {
        return if $jci_ShakeAnimationListener;
        $jci_ShakeAnimationListener = True;
    }

    method initFields_ShakeAnimationListener() {
        self;
    }

    method jinit_ShakeAnimationListener_0() {
        self.jinit_Object_0();
        self.initFields_ShakeAnimationListener();
        self;
    }
    method onSmallShakeEvent_0() {
    }
    method onMediumShakeEvent_0() {
    }
    method onLargeShakeEvent_0() {
    }
    method onShakeEvent_1($shakeEvent is copy) {
    }
    method getType_0() {
        return 0;
    }
}


JR.register('org::allbinary::animation::transition::shake::ShakeAnimationListener', org::allbinary::animation::transition::shake::ShakeAnimationListener);

