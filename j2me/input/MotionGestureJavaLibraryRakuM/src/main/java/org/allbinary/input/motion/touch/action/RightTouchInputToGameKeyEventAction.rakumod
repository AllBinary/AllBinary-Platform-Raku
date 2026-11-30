# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_RightTouchInputToGameKeyEventAction;
my $jsf_RightTouchInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::touch::action::RightTouchInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_RightTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::RightTouchInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_RightTouchInputToGameKeyEventAction;
        $jci_RightTouchInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_RightTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_RightTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::RightTouchInputToGameKeyEventAction.jclinit; $jsf_RightTouchInputToGameKeyEventAction__instance }

    method initFields_RightTouchInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_RightTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::RightTouchInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_RightTouchInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_RightTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::touch::action::RightTouchInputToGameKeyEventAction').new.jinit_RightTouchInputToGameKeyEventAction_0();
        }
        return $jsf_RightTouchInputToGameKeyEventAction__instance;
    }
    method jinit_RightTouchInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Right Action', JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_RIGHT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_RightTouchInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::touch::action::RightTouchInputToGameKeyEventAction', org::allbinary::input::motion::touch::action::RightTouchInputToGameKeyEventAction);

