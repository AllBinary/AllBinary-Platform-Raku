# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInputStrings;
my $jsf_GameInputStrings__instance = Any;

class org::allbinary::game::input::GameInputStrings is java::lang::Object {
    has $.jf_PROCESS_INPUT is rw = Any;
    has $.jf_KEY_PRESSED is rw = Any;
    has $.jf_KEY_RELEASED is rw = Any;
    has $.jf_KEY_REPEATED is rw = Any;
    has $.jf_ON_PRESS_GAME_KEY is rw = Any;
    has $.jf_ON_DOWN_GAME_KEY is rw = Any;
    has $.jf_ON_UP_GAME_KEY is rw = Any;
    has $.jf_NO_KEY is rw = Any;
    has $.jf_ADD_KEY_EVENT is rw = Any;
    has $.jf_REMOVE_KEY_EVENT is rw = Any;
    has $.jf_STRAFE_LEFT is rw = Any;
    has $.jf_STRAFE_RIGHT is rw = Any;
    has $.jf_PROCESS_MOTION_INPUT is rw = Any;
    has $.jf_UDPATE_CURRENT_TOUCH_INPUT_FACTORY is rw = Any;
    has $.jf_ENABLE_PLAYER_GAME_INPUTS is rw = Any;
    has $.jf_ENABLE_PLAYER_GAME_INPUT is rw = Any;

    submethod TWEAK() { $jci_GameInputStrings or org::allbinary::game::input::GameInputStrings.jclinit; }

    method jclinit() {
        return if $jci_GameInputStrings;
        $jci_GameInputStrings = True;
        $jsf_GameInputStrings__instance = JR.c('org::allbinary::game::input::GameInputStrings').new.jinit_GameInputStrings_0();
    }
    method jsget_instance() is rw { $jci_GameInputStrings or org::allbinary::game::input::GameInputStrings.jclinit; $jsf_GameInputStrings__instance }

    method initFields_GameInputStrings() {
        $!jf_PROCESS_INPUT = 'processInput';
        $!jf_KEY_PRESSED = 'keyPressed';
        $!jf_KEY_RELEASED = 'keyReleased';
        $!jf_KEY_REPEATED = 'keyRepeated';
        $!jf_ON_PRESS_GAME_KEY = 'onPressGameKeyEvent';
        $!jf_ON_DOWN_GAME_KEY = 'onDownGameKeyEvent';
        $!jf_ON_UP_GAME_KEY = 'onUpGameKeyEvent';
        $!jf_NO_KEY = 'Key Code Not Mapped For Game: ';
        $!jf_ADD_KEY_EVENT = 'addGameKeyEvent';
        $!jf_REMOVE_KEY_EVENT = 'removeGameKeyEvent';
        $!jf_STRAFE_LEFT = 'strafeLeft';
        $!jf_STRAFE_RIGHT = 'strafeRight';
        $!jf_PROCESS_MOTION_INPUT = 'processMotionInput';
        $!jf_UDPATE_CURRENT_TOUCH_INPUT_FACTORY = 'updateCurrentTouchInputFactory';
        $!jf_ENABLE_PLAYER_GAME_INPUTS = 'Enabling PlayerGameInputs: ';
        $!jf_ENABLE_PLAYER_GAME_INPUT = 'Enabling PlayerGameInput: ';
        self;
    }

    method jinit_GameInputStrings_0() {
        self.jinit_Object_0();
        self.initFields_GameInputStrings();
        self;
    }
    method getInstance_0() {
        $jci_GameInputStrings or org::allbinary::game::input::GameInputStrings.jclinit;
        return $jsf_GameInputStrings__instance;
    }
}


JR.register('org::allbinary::game::input::GameInputStrings', org::allbinary::game::input::GameInputStrings);

