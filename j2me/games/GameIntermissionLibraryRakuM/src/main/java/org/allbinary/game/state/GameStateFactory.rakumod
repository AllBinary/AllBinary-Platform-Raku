# Generated Code Do Not Modify
# package org.allbinary.game.state
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameStateFactory;
my $jsf_GameStateFactory__instance = Any;

class org::allbinary::game::state::GameStateFactory is java::lang::Object {
    has $.jf_index is rw = 0;
    has $.jf_NO_GAME_STATE is rw = Any;
    has $.jf_PLAYING_GAME_STATE is rw = Any;
    has $.jf_SHOW_END_RESULT_GAME_STATE is rw = Any;
    has $.jf_SHOW_HIGH_SCORE_GAME_STATE is rw = Any;

    submethod TWEAK() { $jci_GameStateFactory or org::allbinary::game::state::GameStateFactory.jclinit; }

    method jclinit() {
        return if $jci_GameStateFactory;
        $jci_GameStateFactory = True;
        $jsf_GameStateFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_GameStateFactory or org::allbinary::game::state::GameStateFactory.jclinit; $jsf_GameStateFactory__instance }

    method initFields_GameStateFactory() {
        $!jf_index = 0;
        $!jf_NO_GAME_STATE = self.createGameState_1('NO_GAME_STATE');
        $!jf_PLAYING_GAME_STATE = self.createGameState_1('PLAYING_GAME_STATE');
        $!jf_SHOW_END_RESULT_GAME_STATE = self.createGameState_1('SHOW_END_RESULT_GAME_STATE');
        $!jf_SHOW_HIGH_SCORE_GAME_STATE = self.createGameState_1('SHOW_HIGH_SCORE_GAME_STATE');
        self;
    }
    method getInstance_0() {
        $jci_GameStateFactory or org::allbinary::game::state::GameStateFactory.jclinit;
        if ((JR.same($jsf_GameStateFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_GameStateFactory__instance = JR.c('org::allbinary::game::state::GameStateFactory').new.jinit_GameStateFactory_0();
        }
        return $jsf_GameStateFactory__instance;
    }
    method jinit_GameStateFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameStateFactory();
        self;
    }
    method createGameState_1($name is copy) {
        return JR.c('org::allbinary::game::state::GameState').new.jinit_GameState_2($name, JR.postInc('INT', $!jf_index, 1));
    }
}


JR.register('org::allbinary::game::state::GameStateFactory', org::allbinary::game::state::GameStateFactory);

