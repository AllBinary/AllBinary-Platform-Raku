# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface;
my $jci_MotionInputMappingEventListener;

class org::allbinary::game::input::mapping::MotionInputMappingEventListener is java::lang::Object does org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface {

    submethod TWEAK() { $jci_MotionInputMappingEventListener or org::allbinary::game::input::mapping::MotionInputMappingEventListener.jclinit; }

    method jclinit() {
        return if $jci_MotionInputMappingEventListener;
        $jci_MotionInputMappingEventListener = True;
    }

    method initFields_MotionInputMappingEventListener() {
        self;
    }

    method jinit_MotionInputMappingEventListener_0() {
        self.jinit_Object_0();
        self.initFields_MotionInputMappingEventListener();
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onInputMappingEvent_1($inputMappingEvent is copy) {
        JR.c('org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory').getInstance_0().updateAll_0();
        JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().updateAll_1($inputMappingEvent.getInputToGameKeyMapping_0());
    }
}


JR.register('org::allbinary::game::input::mapping::MotionInputMappingEventListener', org::allbinary::game::input::mapping::MotionInputMappingEventListener);

