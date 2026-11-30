# Generated Code Do Not Modify
# package org.allbinary.input.motion.trackball.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_LeftTrackballInputToGameKeyEventAction;
my $jsf_LeftTrackballInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::trackball::action::LeftTrackballInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_LeftTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::LeftTrackballInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_LeftTrackballInputToGameKeyEventAction;
        $jci_LeftTrackballInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_LeftTrackballInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_LeftTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::LeftTrackballInputToGameKeyEventAction.jclinit; $jsf_LeftTrackballInputToGameKeyEventAction__instance }

    method initFields_LeftTrackballInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_LeftTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::LeftTrackballInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_LeftTrackballInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_LeftTrackballInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::trackball::action::LeftTrackballInputToGameKeyEventAction').new.jinit_LeftTrackballInputToGameKeyEventAction_0();
        }
        return $jsf_LeftTrackballInputToGameKeyEventAction__instance;
    }
    method jinit_LeftTrackballInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Left Action', JR.c('org::allbinary::input::motion::gesture::TrackballMotionGestureFactory').getInstance_0().jf_LEFT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_LeftTrackballInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::trackball::action::LeftTrackballInputToGameKeyEventAction', org::allbinary::input::motion::trackball::action::LeftTrackballInputToGameKeyEventAction);

