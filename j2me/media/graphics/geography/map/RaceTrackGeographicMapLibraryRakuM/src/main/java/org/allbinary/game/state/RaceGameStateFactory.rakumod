# Generated Code Do Not Modify
# package org.allbinary.game.state
use v6.d;
need JR;
need java::lang::Object;
my $jci_RaceGameStateFactory;
my $jsf_RaceGameStateFactory__instance = Any;

class org::allbinary::game::state::RaceGameStateFactory is java::lang::Object {
    has $.jf_START_GAME_STATE is rw = Any;
    has $.jf_YELLOW_LIGHT_GAME_STATE is rw = Any;
    has $.jf_RED_LIGHT_GAME_STATE is rw = Any;

    submethod TWEAK() { $jci_RaceGameStateFactory or org::allbinary::game::state::RaceGameStateFactory.jclinit; }

    method jclinit() {
        return if $jci_RaceGameStateFactory;
        $jci_RaceGameStateFactory = True;
        $jsf_RaceGameStateFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_RaceGameStateFactory or org::allbinary::game::state::RaceGameStateFactory.jclinit; $jsf_RaceGameStateFactory__instance }

    method initFields_RaceGameStateFactory() {
        $!jf_START_GAME_STATE = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0().createGameState_1('START_GAME_STATE');
        $!jf_YELLOW_LIGHT_GAME_STATE = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0().createGameState_1('YELLOW_LIGHT_GAME_STATE');
        $!jf_RED_LIGHT_GAME_STATE = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0().createGameState_1('RED_LIGHT_GAME_STATE');
        self;
    }

    method jinit_RaceGameStateFactory_0() {
        self.jinit_Object_0();
        self.initFields_RaceGameStateFactory();
        self;
    }
    method getInstance_0() {
        $jci_RaceGameStateFactory or org::allbinary::game::state::RaceGameStateFactory.jclinit;
        if ((JR.same($jsf_RaceGameStateFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_RaceGameStateFactory__instance = JR.c('org::allbinary::game::state::RaceGameStateFactory').new.jinit_RaceGameStateFactory_0();
        }
        return $jsf_RaceGameStateFactory__instance;
    }
}


JR.register('org::allbinary::game::state::RaceGameStateFactory', org::allbinary::game::state::RaceGameStateFactory);

