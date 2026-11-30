# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_LeftOrientationInputToGameKeyEventAction;
my $jsf_LeftOrientationInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::gyro::action::LeftOrientationInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_LeftOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::LeftOrientationInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_LeftOrientationInputToGameKeyEventAction;
        $jci_LeftOrientationInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_LeftOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_LeftOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::LeftOrientationInputToGameKeyEventAction.jclinit; $jsf_LeftOrientationInputToGameKeyEventAction__instance }

    method initFields_LeftOrientationInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_LeftOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::LeftOrientationInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_LeftOrientationInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_LeftOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::gyro::action::LeftOrientationInputToGameKeyEventAction').new.jinit_LeftOrientationInputToGameKeyEventAction_0();
        }
        return $jsf_LeftOrientationInputToGameKeyEventAction__instance;
    }
    method jinit_LeftOrientationInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Left Action', JR.c('org::allbinary::input::gyro::OrientationMotionGestureFactory').getInstance_0().jf_LEFT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_LeftOrientationInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::gyro::action::LeftOrientationInputToGameKeyEventAction', org::allbinary::input::motion::gyro::action::LeftOrientationInputToGameKeyEventAction);

