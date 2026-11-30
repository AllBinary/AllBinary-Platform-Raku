# Generated Code Do Not Modify
# package org.allbinary.animation.transition.shake
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShakeAnimationListenerFactory;

class org::allbinary::animation::transition::shake::ShakeAnimationListenerFactory is java::lang::Object {

    submethod TWEAK() { $jci_ShakeAnimationListenerFactory or org::allbinary::animation::transition::shake::ShakeAnimationListenerFactory.jclinit; }

    method jclinit() {
        return if $jci_ShakeAnimationListenerFactory;
        $jci_ShakeAnimationListenerFactory = True;
    }

    method initFields_ShakeAnimationListenerFactory() {
        self;
    }

    method jinit_ShakeAnimationListenerFactory_0() {
        self.jinit_Object_0();
        self.initFields_ShakeAnimationListenerFactory();
        self;
    }
    method getInstance_0() {
        $jci_ShakeAnimationListenerFactory or org::allbinary::animation::transition::shake::ShakeAnimationListenerFactory.jclinit;
        return JR.c('org::allbinary::animation::transition::shake::NoShakeAnimationListener').new.jinit_NoShakeAnimationListener_0();
    }
}


JR.register('org::allbinary::animation::transition::shake::ShakeAnimationListenerFactory', org::allbinary::animation::transition::shake::ShakeAnimationListenerFactory);

