# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
my $jci_RemoteErrorHighScoresSingletonFactory;
my $jsf_RemoteErrorHighScoresSingletonFactory__SINGLETON = Any;

class org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory is java::lang::Object {

    submethod TWEAK() { $jci_RemoteErrorHighScoresSingletonFactory or org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory.jclinit; }

    method jclinit() {
        return if $jci_RemoteErrorHighScoresSingletonFactory;
        $jci_RemoteErrorHighScoresSingletonFactory = True;
        $jsf_RemoteErrorHighScoresSingletonFactory__SINGLETON = JR.c('org::allbinary::game::score::HighScores').new.jinit_HighScores_3(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_LOADING, 'Remote High Scores Did Not Load', JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_PERIODS);
    }
    method jsget_SINGLETON() is rw { $jci_RemoteErrorHighScoresSingletonFactory or org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory.jclinit; $jsf_RemoteErrorHighScoresSingletonFactory__SINGLETON }

    method initFields_RemoteErrorHighScoresSingletonFactory() {
        self;
    }

    method jinit_RemoteErrorHighScoresSingletonFactory_0() {
        self.jinit_Object_0();
        self.initFields_RemoteErrorHighScoresSingletonFactory();
        self;
    }
    method getInstance_0() {
        $jci_RemoteErrorHighScoresSingletonFactory or org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory.jclinit;
        return $jsf_RemoteErrorHighScoresSingletonFactory__SINGLETON;
    }
}


JR.register('org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory', org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory);

