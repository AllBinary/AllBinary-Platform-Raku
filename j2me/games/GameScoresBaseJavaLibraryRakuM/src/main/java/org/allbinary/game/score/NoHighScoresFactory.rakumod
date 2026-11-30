# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresBase;
my $jci_NoHighScoresFactory;
my $jsf_NoHighScoresFactory__instance = Any;

class org::allbinary::game::score::NoHighScoresFactory is org::allbinary::game::score::HighScoresBase {
    has $.jf_logUtil is rw = Any;
    has $.jf_NO_HIGH_SCORES is rw = Any;

    submethod TWEAK() { $jci_NoHighScoresFactory or org::allbinary::game::score::NoHighScoresFactory.jclinit; }

    method jclinit() {
        return if $jci_NoHighScoresFactory;
        $jci_NoHighScoresFactory = True;
        org::allbinary::game::score::HighScoresBase.jclinit;
        $jsf_NoHighScoresFactory__instance = JR.c('org::allbinary::game::score::NoHighScoresFactory').new.jinit_NoHighScoresFactory_0();
    }
    method jsget_instance() is rw { $jci_NoHighScoresFactory or org::allbinary::game::score::NoHighScoresFactory.jclinit; $jsf_NoHighScoresFactory__instance }

    method initFields_NoHighScoresFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_NO_HIGH_SCORES = JR.newArray(0, Any);
        self;
    }
    method getInstance_0() {
        $jci_NoHighScoresFactory or org::allbinary::game::score::NoHighScoresFactory.jclinit;
        return $jsf_NoHighScoresFactory__instance;
    }
    method jinit_NoHighScoresFactory_0() {
        self.jinit_HighScoresBase_0();
        self.initFields_NoHighScoresFactory();
        self;
    }
    method fetchHighScores_2($gameInfo is copy, $highScoresResultsListener is copy) {
        $!jf_logUtil.putF_3('Getting No HighScores', self, 'fetchHighScores');
        $highScoresResultsListener.setHighScoresArray_1($!jf_NO_HIGH_SCORES);
    }
    method createHighScoresHelper_0() {
        return JR.c('org::allbinary::game::score::HighScoresHelperBase').new.jinit_HighScoresHelperBase_0();
    }
}


JR.register('org::allbinary::game::score::NoHighScoresFactory', org::allbinary::game::score::NoHighScoresFactory);

