# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_DownTouchInputToGameKeyEventAction;
my $jsf_DownTouchInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::touch::action::DownTouchInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_DownTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DownTouchInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_DownTouchInputToGameKeyEventAction;
        $jci_DownTouchInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_DownTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_DownTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DownTouchInputToGameKeyEventAction.jclinit; $jsf_DownTouchInputToGameKeyEventAction__instance }

    method initFields_DownTouchInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_DownTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DownTouchInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_DownTouchInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_DownTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::touch::action::DownTouchInputToGameKeyEventAction').new.jinit_DownTouchInputToGameKeyEventAction_0();
        }
        return $jsf_DownTouchInputToGameKeyEventAction__instance;
    }
    method jinit_DownTouchInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Down Action', JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_DOWN, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_DownTouchInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::touch::action::DownTouchInputToGameKeyEventAction', org::allbinary::input::motion::touch::action::DownTouchInputToGameKeyEventAction);

