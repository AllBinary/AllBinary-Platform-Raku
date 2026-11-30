# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_RollLeftOrientationInputToGameKeyEventAction;
my $jsf_RollLeftOrientationInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::gyro::action::RollLeftOrientationInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_RollLeftOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::RollLeftOrientationInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_RollLeftOrientationInputToGameKeyEventAction;
        $jci_RollLeftOrientationInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_RollLeftOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_RollLeftOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::RollLeftOrientationInputToGameKeyEventAction.jclinit; $jsf_RollLeftOrientationInputToGameKeyEventAction__instance }

    method initFields_RollLeftOrientationInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_RollLeftOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::RollLeftOrientationInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_RollLeftOrientationInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_RollLeftOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::gyro::action::RollLeftOrientationInputToGameKeyEventAction').new.jinit_RollLeftOrientationInputToGameKeyEventAction_0();
        }
        return $jsf_RollLeftOrientationInputToGameKeyEventAction__instance;
    }
    method jinit_RollLeftOrientationInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Roll Left Action', JR.c('org::allbinary::input::gyro::OrientationMotionGestureFactory').getInstance_0().jf_ROLL_LEFT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_RollLeftOrientationInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::gyro::action::RollLeftOrientationInputToGameKeyEventAction', org::allbinary::input::motion::gyro::action::RollLeftOrientationInputToGameKeyEventAction);

