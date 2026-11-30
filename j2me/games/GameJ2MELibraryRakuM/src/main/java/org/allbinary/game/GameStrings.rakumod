# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameStrings;
my $jsf_GameStrings__instance = Any;

class org::allbinary::game::GameStrings is java::lang::Object {
    has $.jf_PROCESS_TICK is rw = Any;
    has $.jf_ON_GAME_INITIALIZED is rw = Any;
    has $.jf_UPDATESURFACE is rw = Any;
    has $.jf_ON_SET_DISPLAYABLE is rw = Any;
    has $.jf_UNPAUSE is rw = Any;
    has $.jf_TOGGLE_MENU is rw = Any;
    has $.jf_SET_GAME_OVER is rw = Any;
    has $.jf_GAME_STATE is rw = Any;
    has $.jf_SET_GAME_STATE is rw = Any;
    has $.jf_STOP_GAME_CANVAS_RUNNABLE_INTERFACE is rw = Any;

    submethod TWEAK() { $jci_GameStrings or org::allbinary::game::GameStrings.jclinit; }

    method jclinit() {
        return if $jci_GameStrings;
        $jci_GameStrings = True;
        $jsf_GameStrings__instance = JR.c('org::allbinary::game::GameStrings').new.jinit_GameStrings_0();
    }
    method jsget_instance() is rw { $jci_GameStrings or org::allbinary::game::GameStrings.jclinit; $jsf_GameStrings__instance }

    method initFields_GameStrings() {
        $!jf_PROCESS_TICK = 'processTick';
        $!jf_ON_GAME_INITIALIZED = 'onGameInitialized';
        $!jf_UPDATESURFACE = 'updateSurface';
        $!jf_ON_SET_DISPLAYABLE = 'onSetDisplayable';
        $!jf_UNPAUSE = 'unPause';
        $!jf_TOGGLE_MENU = 'toggleMenu';
        $!jf_SET_GAME_OVER = 'setGameOver';
        $!jf_GAME_STATE = 'Game State: ';
        $!jf_SET_GAME_STATE = 'setGameState';
        $!jf_STOP_GAME_CANVAS_RUNNABLE_INTERFACE = 'stopGameCanvasRunnableInterface';
        self;
    }

    method jinit_GameStrings_0() {
        self.jinit_Object_0();
        self.initFields_GameStrings();
        self;
    }
    method getInstance_0() {
        $jci_GameStrings or org::allbinary::game::GameStrings.jclinit;
        return $jsf_GameStrings__instance;
    }
}


JR.register('org::allbinary::game::GameStrings', org::allbinary::game::GameStrings);

