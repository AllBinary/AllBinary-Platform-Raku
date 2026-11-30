# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicHighScoresGameInfoFactory;
my $jsf_BasicHighScoresGameInfoFactory__SINGLETON = Any;

class org::allbinary::game::BasicHighScoresGameInfoFactory is java::lang::Object {
    has $.jf_MULTI_PLAYER_SERVER is rw = Any;
    has $.jf_SINGLE_PLAYER_SERVER is rw = Any;

    submethod TWEAK() { $jci_BasicHighScoresGameInfoFactory or org::allbinary::game::BasicHighScoresGameInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicHighScoresGameInfoFactory;
        $jci_BasicHighScoresGameInfoFactory = True;
        $jsf_BasicHighScoresGameInfoFactory__SINGLETON = JR.c('org::allbinary::game::BasicHighScoresGameInfoFactory').new.jinit_BasicHighScoresGameInfoFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_BasicHighScoresGameInfoFactory or org::allbinary::game::BasicHighScoresGameInfoFactory.jclinit; $jsf_BasicHighScoresGameInfoFactory__SINGLETON }

    method initFields_BasicHighScoresGameInfoFactory() {
        $!jf_MULTI_PLAYER_SERVER = JR.c('org::allbinary::game::GameInfo').new.jinit_GameInfo_5(JR.c('org::allbinary::game::GameTypeFactory').getInstance_0().jf_MULTI_PLAYER, JR.c('org::allbinary::game::GameMode').jsget_SERVER, JR.c('org::allbinary::game::PlayerTypesFactory').getInstance_0().jf_PLAYER_TYPE_ONE, 0, 0);
        $!jf_SINGLE_PLAYER_SERVER = JR.c('org::allbinary::game::GameInfo').new.jinit_GameInfo_5(JR.c('org::allbinary::game::GameTypeFactory').getInstance_0().jf_SINGLE_PLAYER, JR.c('org::allbinary::game::GameMode').jsget_SERVER, JR.c('org::allbinary::game::PlayerTypesFactory').getInstance_0().jf_PLAYER_TYPE_ONE, 0, 0);
        self;
    }

    method jinit_BasicHighScoresGameInfoFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicHighScoresGameInfoFactory();
        self;
    }
    method getInstance_0() {
        $jci_BasicHighScoresGameInfoFactory or org::allbinary::game::BasicHighScoresGameInfoFactory.jclinit;
        return $jsf_BasicHighScoresGameInfoFactory__SINGLETON;
    }
}


JR.register('org::allbinary::game::BasicHighScoresGameInfoFactory', org::allbinary::game::BasicHighScoresGameInfoFactory);

