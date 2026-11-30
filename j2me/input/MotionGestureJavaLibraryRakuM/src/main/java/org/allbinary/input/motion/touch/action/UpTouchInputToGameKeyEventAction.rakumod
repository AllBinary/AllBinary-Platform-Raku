# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_UpTouchInputToGameKeyEventAction;
my $jsf_UpTouchInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::touch::action::UpTouchInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_UpTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::UpTouchInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_UpTouchInputToGameKeyEventAction;
        $jci_UpTouchInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_UpTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_UpTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::UpTouchInputToGameKeyEventAction.jclinit; $jsf_UpTouchInputToGameKeyEventAction__instance }

    method initFields_UpTouchInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_UpTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::UpTouchInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_UpTouchInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_UpTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::touch::action::UpTouchInputToGameKeyEventAction').new.jinit_UpTouchInputToGameKeyEventAction_0();
        }
        return $jsf_UpTouchInputToGameKeyEventAction__instance;
    }
    method jinit_UpTouchInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Up Action', JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_UP, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_UpTouchInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::touch::action::UpTouchInputToGameKeyEventAction', org::allbinary::input::motion::touch::action::UpTouchInputToGameKeyEventAction);

