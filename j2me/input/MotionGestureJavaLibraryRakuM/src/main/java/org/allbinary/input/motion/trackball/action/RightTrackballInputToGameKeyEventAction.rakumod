# Generated Code Do Not Modify
# package org.allbinary.input.motion.trackball.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_RightTrackballInputToGameKeyEventAction;
my $jsf_RightTrackballInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::trackball::action::RightTrackballInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_RightTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::RightTrackballInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_RightTrackballInputToGameKeyEventAction;
        $jci_RightTrackballInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_RightTrackballInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_RightTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::RightTrackballInputToGameKeyEventAction.jclinit; $jsf_RightTrackballInputToGameKeyEventAction__instance }

    method initFields_RightTrackballInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_RightTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::RightTrackballInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_RightTrackballInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_RightTrackballInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::trackball::action::RightTrackballInputToGameKeyEventAction').new.jinit_RightTrackballInputToGameKeyEventAction_0();
        }
        return $jsf_RightTrackballInputToGameKeyEventAction__instance;
    }
    method jinit_RightTrackballInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Right Action', JR.c('org::allbinary::input::motion::gesture::TrackballMotionGestureFactory').getInstance_0().jf_RIGHT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_RightTrackballInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::trackball::action::RightTrackballInputToGameKeyEventAction', org::allbinary::input::motion::trackball::action::RightTrackballInputToGameKeyEventAction);

