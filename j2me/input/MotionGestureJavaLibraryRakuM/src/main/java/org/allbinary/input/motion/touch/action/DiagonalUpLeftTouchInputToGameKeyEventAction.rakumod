# Generated Code Do Not Modify
# package org.allbinary.input.motion.touch.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
my $jci_DiagonalUpLeftTouchInputToGameKeyEventAction;
my $jsf_DiagonalUpLeftTouchInputToGameKeyEventAction__instance = Any;

class org::allbinary::input::motion::touch::action::DiagonalUpLeftTouchInputToGameKeyEventAction is org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent {

    submethod TWEAK() { $jci_DiagonalUpLeftTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalUpLeftTouchInputToGameKeyEventAction.jclinit; }

    method jclinit() {
        return if $jci_DiagonalUpLeftTouchInputToGameKeyEventAction;
        $jci_DiagonalUpLeftTouchInputToGameKeyEventAction = True;
        org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit;
        $jsf_DiagonalUpLeftTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_DiagonalUpLeftTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalUpLeftTouchInputToGameKeyEventAction.jclinit; $jsf_DiagonalUpLeftTouchInputToGameKeyEventAction__instance }

    method initFields_DiagonalUpLeftTouchInputToGameKeyEventAction() {
        self;
    }
    method getInstance_0() {
        $jci_DiagonalUpLeftTouchInputToGameKeyEventAction or org::allbinary::input::motion::touch::action::DiagonalUpLeftTouchInputToGameKeyEventAction.jclinit;
        if ((JR.same($jsf_DiagonalUpLeftTouchInputToGameKeyEventAction__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_DiagonalUpLeftTouchInputToGameKeyEventAction__instance = JR.c('org::allbinary::input::motion::touch::action::DiagonalUpLeftTouchInputToGameKeyEventAction').new.jinit_DiagonalUpLeftTouchInputToGameKeyEventAction_0();
        }
        return $jsf_DiagonalUpLeftTouchInputToGameKeyEventAction__instance;
    }
    method jinit_DiagonalUpLeftTouchInputToGameKeyEventAction_0() {
        self.jinit_GameKeyCompleteMotionGestureInputEvent_3('Diagonal Up Left Action', JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0().jf_DIAGONAL_UP_LEFT, JR.c('org::allbinary::game::input::PlatformInputMappingFactory').getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0());
        self.initFields_DiagonalUpLeftTouchInputToGameKeyEventAction();
        self;
    }
}


JR.register('org::allbinary::input::motion::touch::action::DiagonalUpLeftTouchInputToGameKeyEventAction', org::allbinary::input::motion::touch::action::DiagonalUpLeftTouchInputToGameKeyEventAction);

