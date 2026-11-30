# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_RollRightOrientationInputToGameKeyEventAction;
my $jsf_RollRightOrientationInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::gyro::action::RollRightOrientationInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_RollRightOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::RollRightOrientationInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_RollRightOrientationInputToGameKeyEventAction;
        $jci_RollRightOrientationInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_RollRightOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_RollRightOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::RollRightOrientationInputToGameKeyEventAction.jclinit; $jsf_RollRightOrientationInputToGameKeyEventAction__instance }

    method initFields_RollRightOrientationInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_RollRightOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::RollRightOrientationInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_RollRightOrientationInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_RollRightOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::gyro::action::RollRightOrientationInputToGameKeyEventAction').new.jinit_RollRightOrientationInputToGameKeyEventAction_0();
        }
        return $jsf_RollRightOrientationInputToGameKeyEventAction__instance;
    }
    method jinit_RollRightOrientationInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Roll Right Action', JR.c('org::allbinary::input::gyro::OrientationMotionGestureFactory').getInstance_0().jf_ROLL_RIGHT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_RollRightOrientationInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::gyro::action::RollRightOrientationInputToGameKeyEventAction', org::allbinary::input::motion::gyro::action::RollRightOrientationInputToGameKeyEventAction);

