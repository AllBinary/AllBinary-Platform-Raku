# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_UpOrientationInputToGameKeyEventAction;
my $jsf_UpOrientationInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::gyro::action::UpOrientationInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_UpOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::UpOrientationInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_UpOrientationInputToGameKeyEventAction;
        $jci_UpOrientationInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_UpOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_UpOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::UpOrientationInputToGameKeyEventAction.jclinit; $jsf_UpOrientationInputToGameKeyEventAction__instance }

    method initFields_UpOrientationInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_UpOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::UpOrientationInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_UpOrientationInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_UpOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::gyro::action::UpOrientationInputToGameKeyEventAction').new.jinit_UpOrientationInputToGameKeyEventAction_0();
        }
        return $jsf_UpOrientationInputToGameKeyEventAction__instance;
    }
    method jinit_UpOrientationInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Up Action', JR.c('org::allbinary::input::gyro::OrientationMotionGestureFactory').getInstance_0().jf_UP, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_UpOrientationInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::gyro::action::UpOrientationInputToGameKeyEventAction', org::allbinary::input::motion::gyro::action::UpOrientationInputToGameKeyEventAction);

