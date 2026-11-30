# Generated Code Do Not Modify
# package org.allbinary.input.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_CompleteMotionGestureInputToGameMotionGestureInput;
my $jsf_CompleteMotionGestureInputToGameMotionGestureInput__instance = Any;

class org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput is java::lang::Object {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_CompleteMotionGestureInputToGameMotionGestureInput or org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput.jclinit; }

    method jclinit() {
        return if $jci_CompleteMotionGestureInputToGameMotionGestureInput;
        $jci_CompleteMotionGestureInputToGameMotionGestureInput = True;
        $jsf_CompleteMotionGestureInputToGameMotionGestureInput__instance = JR.c('org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput').new.jinit_CompleteMotionGestureInputToGameMotionGestureInput_0();
    }
    method jsget_instance() is rw { $jci_CompleteMotionGestureInputToGameMotionGestureInput or org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput.jclinit; $jsf_CompleteMotionGestureInputToGameMotionGestureInput__instance }

    method initFields_CompleteMotionGestureInputToGameMotionGestureInput() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_CompleteMotionGestureInputToGameMotionGestureInput_0() {
        self.jinit_Object_0();
        self.initFields_CompleteMotionGestureInputToGameMotionGestureInput();
        self;
    }
    method getInstance_0() {
        $jci_CompleteMotionGestureInputToGameMotionGestureInput or org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput.jclinit;
        return $jsf_CompleteMotionGestureInputToGameMotionGestureInput__instance;
    }
    method init_0() {
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('No Touch Button = No Compound Motion Gestures', self, $!jf_commonStrings.jf_INIT);
    }
}


JR.register('org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput', org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput);

