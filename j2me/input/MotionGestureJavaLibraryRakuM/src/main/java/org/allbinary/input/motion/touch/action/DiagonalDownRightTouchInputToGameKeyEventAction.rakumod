# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_DiagonalDownRightTouchInputToGameKeyEventAction;
my $jsf_DiagonalDownRightTouchInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_DiagonalDownRightTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_DiagonalDownRightTouchInputToGameKeyEventAction;
        $jci_DiagonalDownRightTouchInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_DiagonalDownRightTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_DiagonalDownRightTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction.jclinit; $jsf_DiagonalDownRightTouchInputToGameKeyEventAction__instance }

    method initFields_DiagonalDownRightTouchInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_DiagonalDownRightTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_DiagonalDownRightTouchInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_DiagonalDownRightTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction').new.jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0();
        }
        return $jsf_DiagonalDownRightTouchInputToGameKeyEventAction__instance;
    }
    method jinit_DiagonalDownRightTouchInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Diagonal Down Right Action', JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_DIAGONAL_DOWN_RIGHT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_DiagonalDownRightTouchInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction', org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction);

