# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer
use v6.d;
need JR;
need java::lang::Object;
my $jci_MotionGestureReceiveInterfaceFactory;

class org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory is java::lang::Object {

    submethod TWEAK() { $jci_MotionGestureReceiveInterfaceFactory or org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_MotionGestureReceiveInterfaceFactory;
        $jci_MotionGestureReceiveInterfaceFactory = True;
    }

    method initFields_MotionGestureReceiveInterfaceFactory() {
        self;
    }

    method jinit_MotionGestureReceiveInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_MotionGestureReceiveInterfaceFactory();
        self;
    }
    method getInstance_0() {
        $jci_MotionGestureReceiveInterfaceFactory or org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory.jclinit;
        my $configuration = JR.c('org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory').getInstance_0();
        if ((!$configuration.isExecutingActionsAllowed_0())) {
            return JR.c('org::allbinary::input::motion::gesture::observer::NullCompleteMotionGestureReceiver').new.jinit_NullCompleteMotionGestureReceiver_0();
        } else {
            return JR.c('org::allbinary::input::motion::gesture::observer::ResolveCompleteMotionGestureListener').new.jinit_ResolveCompleteMotionGestureListener_0();
        }
    }
}


JR.register('org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory', org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory);

