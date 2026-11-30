# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
use v6.d;
need JR;
need java::lang::Object;
my $jci_RemoteHighScoresData;
my $jsf_RemoteHighScoresData__SINGLETON = Any;

class org::allbinary::game::score::remote::RemoteHighScoresData is java::lang::Object {
    has $.jf_HIGH_SCORES is rw = Any;
    has $.jf_CUSTOMER_USER_NAME is rw = Any;
    has $.jf_DISPLAY_NAME is rw = Any;
    has $.jf_SCORE is rw = Any;
    has $.jf_GAME_INFO is rw = Any;
    has $.jf_GAME_CONFIGURATION is rw = Any;

    submethod TWEAK() { $jci_RemoteHighScoresData or org::allbinary::game::score::remote::RemoteHighScoresData.jclinit; }

    method jclinit() {
        return if $jci_RemoteHighScoresData;
        $jci_RemoteHighScoresData = True;
        $jsf_RemoteHighScoresData__SINGLETON = JR.c('org::allbinary::game::score::remote::RemoteHighScoresData').new.jinit_RemoteHighScoresData_0();
    }
    method jsget_SINGLETON() is rw { $jci_RemoteHighScoresData or org::allbinary::game::score::remote::RemoteHighScoresData.jclinit; $jsf_RemoteHighScoresData__SINGLETON }

    method initFields_RemoteHighScoresData() {
        $!jf_HIGH_SCORES = 'HIGH_SCORES';
        $!jf_CUSTOMER_USER_NAME = 'CUSTOMER_USER_NAME';
        $!jf_DISPLAY_NAME = 'DISPLAY_NAME';
        $!jf_SCORE = 'SCORE';
        $!jf_GAME_INFO = 'GAME_INFO';
        $!jf_GAME_CONFIGURATION = 'GAME_CONFIGURATION';
        self;
    }

    method jinit_RemoteHighScoresData_0() {
        self.jinit_Object_0();
        self.initFields_RemoteHighScoresData();
        self;
    }
    method getInstance_0() {
        $jci_RemoteHighScoresData or org::allbinary::game::score::remote::RemoteHighScoresData.jclinit;
        return $jsf_RemoteHighScoresData__SINGLETON;
    }
}


JR.register('org::allbinary::game::score::remote::RemoteHighScoresData', org::allbinary::game::score::remote::RemoteHighScoresData);

