# Generated Code Do Not Modify
# package org.allbinary.input.motion.trackball.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_UpTrackballInputToGameKeyEventAction;
my $jsf_UpTrackballInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::trackball::action::UpTrackballInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_UpTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::UpTrackballInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_UpTrackballInputToGameKeyEventAction;
        $jci_UpTrackballInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_UpTrackballInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_UpTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::UpTrackballInputToGameKeyEventAction.jclinit; $jsf_UpTrackballInputToGameKeyEventAction__instance }

    method initFields_UpTrackballInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_UpTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::UpTrackballInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_UpTrackballInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_UpTrackballInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::trackball::action::UpTrackballInputToGameKeyEventAction').new.jinit_UpTrackballInputToGameKeyEventAction_0();
        }
        return $jsf_UpTrackballInputToGameKeyEventAction__instance;
    }
    method jinit_UpTrackballInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Up Action', JR.c('org::allbinary::input::motion::gesture::TrackballMotionGestureFactory').getInstance_0().jf_UP, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_UpTrackballInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::trackball::action::UpTrackballInputToGameKeyEventAction', org::allbinary::input::motion::trackball::action::UpTrackballInputToGameKeyEventAction);

