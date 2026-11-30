# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::CompleteMotionGestureInputEvent;
need org::allbinary::game::input::GameKeyEventSourceInterface;
my $jci_GameKeyCompleteMotionGestureInputEvent;

class org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent is org::allbinary::game::input::CompleteMotionGestureInputEvent does org::allbinary::game::input::GameKeyEventSourceInterface {
    has $.jf_gameKey is rw = Any;
    has $.jf_gameKeyEvent is rw = Any;

    submethod TWEAK() { $jci_GameKeyCompleteMotionGestureInputEvent or org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit; }

    method jclinit() {
        return if $jci_GameKeyCompleteMotionGestureInputEvent;
        $jci_GameKeyCompleteMotionGestureInputEvent = True;
        org::allbinary::game::input::CompleteMotionGestureInputEvent.jclinit;
    }

    method initFields_GameKeyCompleteMotionGestureInputEvent() {
        $!jf_gameKey = JR.c('org::allbinary::game::input::GameKey').jsget_NULL_GAME_KEY;
        $!jf_gameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE;
        self;
    }
    method jinit_GameKeyCompleteMotionGestureInputEvent_3($name is copy, $motionGestureInput is copy, $inputToGameKeyMapping is copy) {
        self.jinit_CompleteMotionGestureInputEvent_2($name, $motionGestureInput);
        self.initFields_GameKeyCompleteMotionGestureInputEvent();
        self;
    }
    method getSourceId_0() {
        return 0;
    }
    method update_0() {
    }
    method setGameKeyEvent_1($gameKeyEvent is copy) {
        $!jf_gameKeyEvent = $gameKeyEvent;
    }
    method getGameKeyEvent_0() {
        return $!jf_gameKeyEvent;
    }
    method setGameKey_1($gameKey is copy) {
        $!jf_gameKey = $gameKey;
    }
    method getGameKey_0() {
        return $!jf_gameKey;
    }
}


JR.register('org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent', org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent);

