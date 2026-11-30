# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_IntermissionFactory;
my $jsf_IntermissionFactory__instance = Any;

class org::allbinary::game::IntermissionFactory is java::lang::Object {
    has $.jf_START_LEVEL_INTERMISSION_GAME_STATE is rw = Any;
    has $.jf_WAIT_LEVEL_INTERMISSION_GAME_STATE is rw = Any;
    has $.jf_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE is rw = Any;
    has $.jf_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE is rw = Any;

    submethod TWEAK() { $jci_IntermissionFactory or org::allbinary::game::IntermissionFactory.jclinit; }

    method jclinit() {
        return if $jci_IntermissionFactory;
        $jci_IntermissionFactory = True;
        $jsf_IntermissionFactory__instance = JR.c('org::allbinary::game::IntermissionFactory').new.jinit_IntermissionFactory_0();
    }
    method jsget_instance() is rw { $jci_IntermissionFactory or org::allbinary::game::IntermissionFactory.jclinit; $jsf_IntermissionFactory__instance }

    method initFields_IntermissionFactory() {
        $!jf_START_LEVEL_INTERMISSION_GAME_STATE = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0().createGameState_1('START_LEVEL_INTERMISSION_GAME_STATE');
        $!jf_WAIT_LEVEL_INTERMISSION_GAME_STATE = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0().createGameState_1('WAIT_LEVEL_INTERMISSION_GAME_STATE');
        $!jf_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0().createGameState_1('SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE');
        $!jf_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0().createGameState_1('SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE');
        self;
    }

    method jinit_IntermissionFactory_0() {
        self.jinit_Object_0();
        self.initFields_IntermissionFactory();
        self;
    }
    method getInstance_0() {
        $jci_IntermissionFactory or org::allbinary::game::IntermissionFactory.jclinit;
        return $jsf_IntermissionFactory__instance;
    }
}


JR.register('org::allbinary::game::IntermissionFactory', org::allbinary::game::IntermissionFactory);

