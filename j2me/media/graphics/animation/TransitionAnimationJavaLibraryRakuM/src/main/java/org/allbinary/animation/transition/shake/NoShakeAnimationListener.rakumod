# Generated Code Do Not Modify
# package org.allbinary.animation.transition.shake
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::transition::shake::ShakeAnimationListener;
my $jci_NoShakeAnimationListener;
my $jsf_NoShakeAnimationListener__NO_SHAKE_ANIMATION_LISTENER = Any;

class org::allbinary::animation::transition::shake::NoShakeAnimationListener is org::allbinary::animation::transition::shake::ShakeAnimationListener {

    submethod TWEAK() { $jci_NoShakeAnimationListener or org::allbinary::animation::transition::shake::NoShakeAnimationListener.jclinit; }

    method jclinit() {
        return if $jci_NoShakeAnimationListener;
        $jci_NoShakeAnimationListener = True;
        org::allbinary::animation::transition::shake::ShakeAnimationListener.jclinit;
        $jsf_NoShakeAnimationListener__NO_SHAKE_ANIMATION_LISTENER = JR.c('org::allbinary::animation::transition::shake::NoShakeAnimationListener').new.jinit_NoShakeAnimationListener_0();
    }
    method jsget_NO_SHAKE_ANIMATION_LISTENER() is rw { $jci_NoShakeAnimationListener or org::allbinary::animation::transition::shake::NoShakeAnimationListener.jclinit; $jsf_NoShakeAnimationListener__NO_SHAKE_ANIMATION_LISTENER }

    method initFields_NoShakeAnimationListener() {
        self;
    }

    method jinit_NoShakeAnimationListener_0() {
        self.jinit_ShakeAnimationListener_0();
        self.initFields_NoShakeAnimationListener();
        self;
    }
}


JR.register('org::allbinary::animation::transition::shake::NoShakeAnimationListener', org::allbinary::animation::transition::shake::NoShakeAnimationListener);

