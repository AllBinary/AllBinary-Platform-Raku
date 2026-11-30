# Generated Code Do Not Modify
# package org.allbinary.game
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameInfoData;
my $jsf_GameInfoData__instance = Any;

class org::allbinary::game::GameInfoData is java::lang::Object {
    has $.jf_GAME_TYPE is rw = Any;
    has $.jf_GAME_MODE is rw = Any;
    has $.jf_PLAYER_TYPE is rw = Any;
    has $.jf_HIGHEST_LEVEL is rw = Any;
    has $.jf_CURRENT_LEVEL is rw = Any;
    has $.jf_SOFTWARE_INFORMATION is rw = Any;

    submethod TWEAK() { $jci_GameInfoData or org::allbinary::game::GameInfoData.jclinit; }

    method jclinit() {
        return if $jci_GameInfoData;
        $jci_GameInfoData = True;
        $jsf_GameInfoData__instance = JR.c('org::allbinary::game::GameInfoData').new.jinit_GameInfoData_0();
    }
    method jsget_instance() is rw { $jci_GameInfoData or org::allbinary::game::GameInfoData.jclinit; $jsf_GameInfoData__instance }

    method initFields_GameInfoData() {
        $!jf_GAME_TYPE = 'GAME_TYPE';
        $!jf_GAME_MODE = 'GAME_MODE';
        $!jf_PLAYER_TYPE = 'PLAYER_TYPE';
        $!jf_HIGHEST_LEVEL = 'HIGHEST_LEVEL';
        $!jf_CURRENT_LEVEL = 'CURRENT_LEVEL';
        $!jf_SOFTWARE_INFORMATION = 'SOFTWARE_INFORMATION';
        self;
    }
    method getInstance_0() {
        $jci_GameInfoData or org::allbinary::game::GameInfoData.jclinit;
        return $jsf_GameInfoData__instance;
    }
    method jinit_GameInfoData_0() {
        self.jinit_Object_0();
        self.initFields_GameInfoData();
        self;
    }
}


JR.register('org::allbinary::game::GameInfoData', org::allbinary::game::GameInfoData);

