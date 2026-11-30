# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_DiagonalUpRightTouchInputToGameKeyEventAction;
my $jsf_DiagonalUpRightTouchInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::touch::action::DiagonalUpRightTouchInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_DiagonalUpRightTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalUpRightTouchInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_DiagonalUpRightTouchInputToGameKeyEventAction;
        $jci_DiagonalUpRightTouchInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_DiagonalUpRightTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_DiagonalUpRightTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalUpRightTouchInputToGameKeyEventAction.jclinit; $jsf_DiagonalUpRightTouchInputToGameKeyEventAction__instance }

    method initFields_DiagonalUpRightTouchInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_DiagonalUpRightTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalUpRightTouchInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_DiagonalUpRightTouchInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_DiagonalUpRightTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::touch::action::DiagonalUpRightTouchInputToGameKeyEventAction').new.jinit_DiagonalUpRightTouchInputToGameKeyEventAction_0();
        }
        return $jsf_DiagonalUpRightTouchInputToGameKeyEventAction__instance;
    }
    method jinit_DiagonalUpRightTouchInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Diagonal Up Right Action', JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_DIAGONAL_UP_RIGHT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_DiagonalUpRightTouchInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::touch::action::DiagonalUpRightTouchInputToGameKeyEventAction', org::allbinary::input::motion::touch::action::DiagonalUpRightTouchInputToGameKeyEventAction);

