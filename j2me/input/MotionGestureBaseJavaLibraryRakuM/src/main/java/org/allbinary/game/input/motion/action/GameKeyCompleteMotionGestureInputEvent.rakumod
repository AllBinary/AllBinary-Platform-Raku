# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::CompleteMotionGestureInputEvent;
need org::allbinary::game::input::GameKeyEventSourceInterface;
my $jci_GameKeyCompleteMotionGestureInputEvent;

class org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent is org::allbinary::game::input::CompleteMotionGestureInputEvent does org::allbinary::game::input::GameKeyEventSourceInterface {
    has $.jf_gameKeyEventFactory is rw = Any;
    has $.jf_SOURCE_ID is rw = 0;
    has $.jf_gameKey is rw = Any;
    has $.jf_gameKeyEvent is rw = Any;
    has $.jf_inputToGameKeyMapping is rw = Any;

    submethod TWEAK() { $jci_GameKeyCompleteMotionGestureInputEvent or org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent.jclinit; }

    method jclinit() {
        return if $jci_GameKeyCompleteMotionGestureInputEvent;
        $jci_GameKeyCompleteMotionGestureInputEvent = True;
        org::allbinary::game::input::CompleteMotionGestureInputEvent.jclinit;
    }

    method initFields_GameKeyCompleteMotionGestureInputEvent() {
        $!jf_gameKeyEventFactory = JR.c('org::allbinary::game::input::event::GameKeyEventFactory').getInstance_0();
        $!jf_SOURCE_ID = $!jf_gameKeyEventFactory.jf_MOTION_GESTURE_SOURCE_ID;
        $!jf_gameKey = JR.c('org::allbinary::game::input::GameKey').jsget_NULL_GAME_KEY;
        $!jf_gameKeyEvent = JR.c('org::allbinary::game::input::event::GameKeyEvent').jsget_NONE;
        self;
    }
    method jinit_GameKeyCompleteMotionGestureInputEvent_3($name is copy, $motionGestureInput is copy, $inputToGameKeyMapping is copy) {
        self.jinit_CompleteMotionGestureInputEvent_2($name, $motionGestureInput);
        self.initFields_GameKeyCompleteMotionGestureInputEvent();
        $!jf_inputToGameKeyMapping = $inputToGameKeyMapping;
        JR.c('org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory').getInstance_0().add_1(self);
        self.update_0();
        self;
    }
    method getSourceId_0() {
        return $!jf_SOURCE_ID;
    }
    method update_0() {
        {
            self.setGameKey_1($!jf_inputToGameKeyMapping.getInstance_1(self.getMotionGestureInput_0().getId_0()));
            self.setGameKeyEvent_1($!jf_gameKeyEventFactory.getInstanceForInput_2(self, self.getGameKey_0()));
            CATCH { default {
                my $jcaughtN68477 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68477, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68477;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            self.jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_UPDATE, $e);
                } else {
                    JR.throw($jcaughtN68477);
                }
            } }
        }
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

