# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_LeftTouchInputToGameKeyEventAction;
my $jsf_LeftTouchInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::touch::action::LeftTouchInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_LeftTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::LeftTouchInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_LeftTouchInputToGameKeyEventAction;
        $jci_LeftTouchInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_LeftTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_LeftTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::LeftTouchInputToGameKeyEventAction.jclinit; $jsf_LeftTouchInputToGameKeyEventAction__instance }

    method initFields_LeftTouchInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_LeftTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::LeftTouchInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_LeftTouchInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_LeftTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::touch::action::LeftTouchInputToGameKeyEventAction').new.jinit_LeftTouchInputToGameKeyEventAction_0();
        }
        return $jsf_LeftTouchInputToGameKeyEventAction__instance;
    }
    method jinit_LeftTouchInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Left Action', JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_LEFT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_LeftTouchInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::touch::action::LeftTouchInputToGameKeyEventAction', org::allbinary::input::motion::touch::action::LeftTouchInputToGameKeyEventAction);

