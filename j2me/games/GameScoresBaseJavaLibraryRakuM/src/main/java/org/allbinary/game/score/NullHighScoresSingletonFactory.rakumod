# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
my $jci_NullHighScoresSingletonFactory;
my $jsf_NullHighScoresSingletonFactory__SINGLETON = Any;

class org::allbinary::game::score::NullHighScoresSingletonFactory is java::lang::Object {

    submethod TWEAK() { $jci_NullHighScoresSingletonFactory or org::allbinary::game::score::NullHighScoresSingletonFactory.jclinit; }

    method jclinit() {
        return if $jci_NullHighScoresSingletonFactory;
        $jci_NullHighScoresSingletonFactory = True;
        $jsf_NullHighScoresSingletonFactory__SINGLETON = JR.c('org::allbinary::game::score::HighScores').new.jinit_HighScores_3(JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_LOADING, 'High Scores Not Loaded', JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_PERIODS);
    }
    method jsget_SINGLETON() is rw { $jci_NullHighScoresSingletonFactory or org::allbinary::game::score::NullHighScoresSingletonFactory.jclinit; $jsf_NullHighScoresSingletonFactory__SINGLETON }

    method initFields_NullHighScoresSingletonFactory() {
        self;
    }

    method jinit_NullHighScoresSingletonFactory_0() {
        self.jinit_Object_0();
        self.initFields_NullHighScoresSingletonFactory();
        self;
    }
    method getInstance_0() {
        $jci_NullHighScoresSingletonFactory or org::allbinary::game::score::NullHighScoresSingletonFactory.jclinit;
        return $jsf_NullHighScoresSingletonFactory__SINGLETON;
    }
}


JR.register('org::allbinary::game::score::NullHighScoresSingletonFactory', org::allbinary::game::score::NullHighScoresSingletonFactory);

