# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresBase;
my $jci_BasicHighScoresFactory;

class org::allbinary::game::score::BasicHighScoresFactory is org::allbinary::game::score::HighScoresBase {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_highScoresArray is rw = Any;
    has $.jf_TOP is rw = Any;
    has $.jf_SCORES is rw = Any;
    has $.jf_PERSONAL_HIGH_SCORES is rw = Any;
    has $.jf_FETCH is rw = Any;

    submethod TWEAK() { $jci_BasicHighScoresFactory or org::allbinary::game::score::BasicHighScoresFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicHighScoresFactory;
        $jci_BasicHighScoresFactory = True;
        org::allbinary::game::score::HighScoresBase.jclinit;
    }

    method initFields_BasicHighScoresFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_highScoresArray = JR.newArray(1, Any);
        $!jf_TOP = 'Top';
        $!jf_SCORES = 'Scores';
        $!jf_PERSONAL_HIGH_SCORES = 'Personal Top Scores';
        $!jf_FETCH = 'fetchHighScores';
        self;
    }
    method jinit_BasicHighScoresFactory_2($abeClientInformation is copy, $softwareInformation is copy) {
        self.jinit_HighScoresBase_0();
        self.initFields_BasicHighScoresFactory();
        $!jf_abeClientInformation = $abeClientInformation;
        self;
    }
    method fetchHighScores_2($gameInfo is copy, $highScoresResultsListener is copy) {
        $!jf_logUtil.putF_3('Getting Local HighScores', self, $!jf_FETCH);
        self.fetchHighScoresPreload_3($gameInfo, $highScoresResultsListener, True);
    }
    method fetchHighScoresPreload_3($gameInfo is copy, $highScoresResultsListener is copy, $preload is copy) {
        {
            $!jf_highScoresArray[0] = JR.c('org::allbinary::game::score::RecordStoreHighScores').getInstance_6($!jf_abeClientInformation, $gameInfo, $!jf_TOP, $!jf_PERSONAL_HIGH_SCORES, $!jf_SCORES, JR.c('org::allbinary::game::score::ScoreComparator').new.jinit_ScoreComparator_1(True));
            $highScoresResultsListener.setHighScoresArray_1($!jf_highScoresArray);
            CATCH { default {
                my $jcaughtN69718 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69718, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69718;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, $!jf_FETCH, $e);
                } else {
                    JR.throw($jcaughtN69718);
                }
            } }
        }
    }
    method createHighScoresHelper_0() {
        return JR.c('org::allbinary::game::score::HighScoresHelper2').new.jinit_HighScoresHelper2_0();
    }
    method loaded_1($index2 is copy) {
        $jci_BasicHighScoresFactory or org::allbinary::game::score::BasicHighScoresFactory.jclinit;
        if (($index2 >= 0)) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::game::score::BasicHighScoresFactory', org::allbinary::game::score::BasicHighScoresFactory);

