# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_DiagonalDownLeftTouchInputToGameKeyEventAction;
my $jsf_DiagonalDownLeftTouchInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::touch::action::DiagonalDownLeftTouchInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_DiagonalDownLeftTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalDownLeftTouchInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_DiagonalDownLeftTouchInputToGameKeyEventAction;
        $jci_DiagonalDownLeftTouchInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_DiagonalDownLeftTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_DiagonalDownLeftTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalDownLeftTouchInputToGameKeyEventAction.jclinit; $jsf_DiagonalDownLeftTouchInputToGameKeyEventAction__instance }

    method initFields_DiagonalDownLeftTouchInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_DiagonalDownLeftTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalDownLeftTouchInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_DiagonalDownLeftTouchInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_DiagonalDownLeftTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::touch::action::DiagonalDownLeftTouchInputToGameKeyEventAction').new.jinit_DiagonalDownLeftTouchInputToGameKeyEventAction_0();
        }
        return $jsf_DiagonalDownLeftTouchInputToGameKeyEventAction__instance;
    }
    method jinit_DiagonalDownLeftTouchInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Diagonal Down Left Action', JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_DIAGONAL_DOWN_LEFT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_DiagonalDownLeftTouchInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::touch::action::DiagonalDownLeftTouchInputToGameKeyEventAction', org::allbinary::input::motion::touch::action::DiagonalDownLeftTouchInputToGameKeyEventAction);

