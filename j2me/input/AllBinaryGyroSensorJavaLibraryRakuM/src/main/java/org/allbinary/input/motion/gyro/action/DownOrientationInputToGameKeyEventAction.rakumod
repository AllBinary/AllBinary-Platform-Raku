# Generated Code Do Not Modify
# package org.allbinary.input.motion.gyro.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_DownOrientationInputToGameKeyEventAction;
my $jsf_DownOrientationInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::gyro::action::DownOrientationInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_DownOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::DownOrientationInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_DownOrientationInputToGameKeyEventAction;
        $jci_DownOrientationInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_DownOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_DownOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::DownOrientationInputToGameKeyEventAction.jclinit; $jsf_DownOrientationInputToGameKeyEventAction__instance }

    method initFields_DownOrientationInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_DownOrientationInputToGameKeyEventAction or org::allbinary::input::motion::gyro::action::DownOrientationInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_DownOrientationInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_DownOrientationInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::gyro::action::DownOrientationInputToGameKeyEventAction').new.jinit_DownOrientationInputToGameKeyEventAction_0();
        }
        return $jsf_DownOrientationInputToGameKeyEventAction__instance;
    }
    method jinit_DownOrientationInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Down Action', JR.c('org::allbinary::input::gyro::OrientationMotionGestureFactory').getInstance_0().jf_DOWN, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_DownOrientationInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::gyro::action::DownOrientationInputToGameKeyEventAction', org::allbinary::input::motion::gyro::action::DownOrientationInputToGameKeyEventAction);

