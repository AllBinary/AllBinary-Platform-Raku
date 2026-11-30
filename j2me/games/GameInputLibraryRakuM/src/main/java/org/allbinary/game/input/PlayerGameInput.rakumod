# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::GameInput;
need org::allbinary::game::input::event::GameKeyEventListenerInterface;
my $jci_PlayerGameInput;

class org::allbinary::game::input::PlayerGameInput is org::allbinary::game::input::GameInput does org::allbinary::game::input::event::GameKeyEventListenerInterface {
    has $.jf_gameInputStrings is rw = Any;
    has $.jf_playerInputId is rw = 0;

    submethod TWEAK() { $jci_PlayerGameInput or org::allbinary::game::input::PlayerGameInput.jclinit; }

    method jclinit() {
        return if $jci_PlayerGameInput;
        $jci_PlayerGameInput = True;
        org::allbinary::game::input::GameInput.jclinit;
    }

    method initFields_PlayerGameInput() {
        $!jf_gameInputStrings = JR.c('org::allbinary::game::input::GameInputStrings').getInstance_0();
        self;
    }
    method jinit_PlayerGameInput_3($gameKeyEventList is copy, $removalGameKeyEventList is copy, $playerInputId is copy) {
        self.jinit_GameInput_2($gameKeyEventList, $removalGameKeyEventList);
        self.initFields_PlayerGameInput();
        $!jf_playerInputId = $playerInputId;
        self;
    }
    method onPressGameKeyEvent_1($gameKeyEvent is copy) {
        self.add_1($gameKeyEvent);
        self.addForRemoval_1($gameKeyEvent);
    }
    method onDownGameKeyEvent_1($gameKeyEvent is copy) {
        self.add_1($gameKeyEvent);
    }
    method onDownKeyEvent_1($gameKeyEvent is copy) {
        self.add_1($gameKeyEvent);
        self.addForRemoval_1($gameKeyEvent);
    }
    method onDownKey_1($gameKeyEvent is copy) {
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1($gameKeyEvent.toString_0()).toString_0(), self, $!jf_gameInputStrings.jf_ON_DOWN_GAME_KEY);
    }
    method onUpGameKeyEvent_1($gameKeyEvent is copy) {
        self.addForRemoval_1($gameKeyEvent);
    }
    method onUpKeyEvent_1($gameKeyEvent is copy) {
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method getPlayerInputId_0() {
        return $!jf_playerInputId;
    }
}


JR.register('org::allbinary::game::input::PlayerGameInput', org::allbinary::game::input::PlayerGameInput);

