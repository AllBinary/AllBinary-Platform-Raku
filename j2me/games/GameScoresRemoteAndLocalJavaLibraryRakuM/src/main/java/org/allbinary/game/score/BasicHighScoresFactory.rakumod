# Generated Code Do Not Modify
# package org.allbinary.game.score
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::HighScoresBase;
need org::allbinary::thread::ARunnable;
my $jci_BasicHighScoresFactory;
my $jci_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1;

class org::allbinary::game::score::BasicHighScoresFactory is org::allbinary::game::score::HighScoresBase {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_softwareInformation is rw = Any;
    has $.jf_highScoresArray is rw = Any;
    has $.jf_TOP is rw = Any;
    has $.jf_SCORES is rw = Any;
    has $.jf_PERSONAL_HIGH_SCORES is rw = Any;
    has $.jf_WORLD_TOP_SCORES is rw = Any;
    has $.jf_FETCH is rw = Any;

    submethod TWEAK() { $jci_BasicHighScoresFactory or org::allbinary::game::score::BasicHighScoresFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicHighScoresFactory;
        $jci_BasicHighScoresFactory = True;
        org::allbinary::game::score::HighScoresBase.jclinit;
    }

    method initFields_BasicHighScoresFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_highScoresArray = JR.newArray(2, Any);
        $!jf_TOP = 'Top';
        $!jf_SCORES = 'Scores';
        $!jf_PERSONAL_HIGH_SCORES = 'Personal Top Scores';
        $!jf_WORLD_TOP_SCORES = 'World Top Scores';
        $!jf_FETCH = 'fetchHighScores';
        self;
    }
    method jinit_BasicHighScoresFactory_2($abeClientInformation is copy, $softwareInformation is copy) {
        self.jinit_HighScoresBase_0();
        self.initFields_BasicHighScoresFactory();
        $!jf_abeClientInformation = $abeClientInformation;
        $!jf_softwareInformation = $softwareInformation;
        self;
    }
    method fetchHighScores_2($gameInfo is copy, $highScoresResultsListener is copy) {
        $!jf_logUtil.putF_3('Getting Remote/Local HighScores', self, $!jf_FETCH);
        self.fetchHighScoresPreload_3($gameInfo, $highScoresResultsListener, True);
    }
    method fetchHighScoresPreload_3($gameInfo is copy, $highScoresResultsListener is copy, $preload is copy) {
        JR.c('org::allbinary::thread::SecondaryThreadPool').getInstance_0().runTask_1(JR.c('org::allbinary::game::score::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1').new.jinit_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1_4($gameInfo, $preload, $highScoresResultsListener, self));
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

class org::allbinary::game::score::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 is org::allbinary::thread::ARunnable {
    has $.jf_gameInfo is rw = Any;
    has $.jf_preload is rw = False;
    has $.jf_highScoresResultsListener is rw = Any;
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 or org::allbinary::game::score::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1.jclinit; }

    method jclinit() {
        return if $jci_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1;
        $jci_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1 = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1() {
        self;
    }
        method jinit_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1_4($gameInfo is copy, $preload is copy, $highScoresResultsListener is copy, $jouter is copy) {
            self.jinit_ARunnable_0();
            self.initFields_BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1();
            $!jf_gameInfo = $gameInfo;
            $!jf_preload = $preload;
            $!jf_highScoresResultsListener = $highScoresResultsListener;
            $!jf_jouter = $jouter;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            {
                $logUtil.putF_3($!jf_jouter.jf_commonStrings.jf_START, self, $!jf_jouter.jf_FETCH);
                $!jf_jouter.jf_highScoresArray[0] = JR.c('org::allbinary::game::score::RecordStoreHighScores').getInstance_6($!jf_jouter.jf_abeClientInformation, $!jf_gameInfo, $!jf_jouter.jf_TOP, $!jf_jouter.jf_PERSONAL_HIGH_SCORES, $!jf_jouter.jf_SCORES, JR.c('org::allbinary::game::score::ScoreComparator').new.jinit_ScoreComparator_1(True));
                my $gameType = $!jf_gameInfo.getGameType_0();
                my $gameTypeFactory = JR.c('org::allbinary::game::GameTypeFactory').getInstance_0();
                my $gameInfo2 = $!jf_gameInfo;
                if (((JR.same($gameType, $gameTypeFactory.jf_SINGLE_PLAYER)) || (JR.same($gameType, $gameTypeFactory.jf_BOT)))) {
                    $gameInfo2 = JR.c('org::allbinary::game::BasicHighScoresGameInfoFactory').getInstance_0().jf_SINGLE_PLAYER_SERVER;
                } elsif ((JR.same($gameType, $gameTypeFactory.jf_MULTI_PLAYER))) {
                    $gameInfo2 = JR.c('org::allbinary::game::BasicHighScoresGameInfoFactory').getInstance_0().jf_MULTI_PLAYER_SERVER;
                }
                $!jf_jouter.jf_highScoresArray[1] = JR.c('org::allbinary::game::score::remote::RemoteHighScores').getInstancePreload_7($!jf_jouter.jf_abeClientInformation, $!jf_jouter.jf_softwareInformation, $gameInfo2, $!jf_jouter.jf_WORLD_TOP_SCORES, $!jf_jouter.jf_SCORES, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE, $!jf_preload);
                $logUtil.putF_3($!jf_jouter.jf_commonStrings.jf_END, self, $!jf_jouter.jf_FETCH);
                JR.c('org::allbinary::game::score::LastFetchHighScoresFactory').getInstance_0().jf_highScoresArray = $!jf_jouter.jf_highScoresArray;
                $!jf_highScoresResultsListener.setHighScoresArray_1($!jf_jouter.jf_highScoresArray);
                CATCH { default {
                    my $jcaughtN71410 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN71410, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN71410;
                $logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, $!jf_jouter.jf_FETCH, $e);
                    } else {
                        JR.throw($jcaughtN71410);
                    }
                } }
            }
        }
}


JR.register('org::allbinary::game::score::BasicHighScoresFactory', org::allbinary::game::score::BasicHighScoresFactory);
JR.register('org::allbinary::game::score::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1', org::allbinary::game::score::BasicHighScoresFactory_BasicHighScoresFactory_Anon_fetchHighScoresPreload_1);

