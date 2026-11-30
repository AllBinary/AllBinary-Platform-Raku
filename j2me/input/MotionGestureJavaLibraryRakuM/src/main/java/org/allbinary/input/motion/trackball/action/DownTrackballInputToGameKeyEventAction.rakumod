# Generated Code Do Not Modify
# package org.allbinary.input.motion.trackball.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_DownTrackballInputToGameKeyEventAction;
my $jsf_DownTrackballInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::trackball::action::DownTrackballInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_DownTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::DownTrackballInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_DownTrackballInputToGameKeyEventAction;
        $jci_DownTrackballInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_DownTrackballInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_DownTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::DownTrackballInputToGameKeyEventAction.jclinit; $jsf_DownTrackballInputToGameKeyEventAction__instance }

    method initFields_DownTrackballInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_DownTrackballInputToGameKeyEventAction or org::allbinary::input::motion::trackball::action::DownTrackballInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_DownTrackballInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_DownTrackballInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::trackball::action::DownTrackballInputToGameKeyEventAction').new.jinit_DownTrackballInputToGameKeyEventAction_0();
        }
        return $jsf_DownTrackballInputToGameKeyEventAction__instance;
    }
    method jinit_DownTrackballInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Down Action', JR.c('org::allbinary::input::motion::gesture::TrackballMotionGestureFactory').getInstance_0().jf_DOWN, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_DownTrackballInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::trackball::action::DownTrackballInputToGameKeyEventAction', org::allbinary::input::motion::trackball::action::DownTrackballInputToGameKeyEventAction);

