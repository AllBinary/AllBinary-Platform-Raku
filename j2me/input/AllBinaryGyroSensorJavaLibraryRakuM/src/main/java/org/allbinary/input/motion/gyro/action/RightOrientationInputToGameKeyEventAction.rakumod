# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_RightOrientationInputToGameKeyEventAction;
my $jsf_RightOrientationInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::gyro::action::RightOrientationInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_RightOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::RightOrientationInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_RightOrientationInputToGameKeyEventAction;
        $jci_RightOrientationInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_RightOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_RightOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::RightOrientationInputToGameKeyEventAction.jclinit; $jsf_RightOrientationInputToGameKeyEventAction__instance }

    method initFields_RightOrientationInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_RightOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::RightOrientationInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_RightOrientationInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_RightOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::gyro::action::RightOrientationInputToGameKeyEventAction').new.jinit_RightOrientationInputToGameKeyEventAction_0();
        }
        return $jsf_RightOrientationInputToGameKeyEventAction__instance;
    }
    method jinit_RightOrientationInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Right Action', JR.c('org::allbinary::input::gyro::OrientationMotionGestureFactory').getInstance_0().jf_RIGHT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_RightOrientationInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::gyro::action::RightOrientationInputToGameKeyEventAction', org::allbinary::input::motion::gyro::action::RightOrientationInputToGameKeyEventAction);

