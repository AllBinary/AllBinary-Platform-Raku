# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameMidletStateFactory;
my $jsf_GameMidletStateFactory__INSTANCE = Any;

class org::allbinary::game::midlet::GameMidletStateFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_currentGameState is rw = Any;

    submethod TWEAK() { $jci_GameMidletStateFactory or org::allbinary::game::midlet::GameMidletStateFactory.jclinit; }

    method jclinit() {
        return if $jci_GameMidletStateFactory;
        $jci_GameMidletStateFactory = True;
        $jsf_GameMidletStateFactory__INSTANCE = JR.c('org::allbinary::game::midlet::GameMidletStateFactory').new.jinit_GameMidletStateFactory_0();
    }
    method jsget_INSTANCE() is rw { $jci_GameMidletStateFactory or org::allbinary::game::midlet::GameMidletStateFactory.jclinit; $jsf_GameMidletStateFactory__INSTANCE }

    method initFields_GameMidletStateFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_currentGameState = JR.c('org::allbinary::game::state::GameStateFactory').getInstance_0().jf_NO_GAME_STATE;
        self;
    }
    method jinit_GameMidletStateFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameMidletStateFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameMidletStateFactory or org::allbinary::game::midlet::GameMidletStateFactory.jclinit;
        return $jsf_GameMidletStateFactory__INSTANCE;
    }
    method getCurrentGameState_0() {
        return $!jf_currentGameState;
    }
    method setCurrentGameState_1($currentGameState is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_CURRENT).append_1(' GameState: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($currentGameState)).toString_0(), self, 'setCurrentGameState');
        $!jf_currentGameState = $currentGameState;
    }
}


JR.register('org::allbinary::game::midlet::GameMidletStateFactory', org::allbinary::game::midlet::GameMidletStateFactory);

