# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorInterface;
my $jci_RemoteHighScoresSubmissionProcessor;

class org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessor is java::lang::Object does org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_noCrypt is rw = Any;

    submethod TWEAK() { $jci_RemoteHighScoresSubmissionProcessor or org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessor.jclinit; }

    method jclinit() {
        return if $jci_RemoteHighScoresSubmissionProcessor;
        $jci_RemoteHighScoresSubmissionProcessor = True;
    }

    method initFields_RemoteHighScoresSubmissionProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_noCrypt = JR.c('org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt').new.jinit_NoCrypt_0();
        self;
    }
    method jinit_RemoteHighScoresSubmissionProcessor_0() {
        self.jinit_Object_0();
        self.initFields_RemoteHighScoresSubmissionProcessor();
        self;
    }
    method process_3($remoteHighScores is copy, $abeClientInformation is copy, $highScore is copy) {
        {
            $!jf_logUtil.putF_3('Begin Remote HighScores Submission', self, $!jf_commonStrings.jf_PROCESS);
            my $gameInfoData = JR.c('org::allbinary::game::GameInfoData').getInstance_0();
            my $hashtable = $abeClientInformation.toHashtable_0();
            JR.c('org::allbinary::util::HashtableUtil').getInstance_0().putAll_2($highScore.getGameInfo_0().toHashtable_0(), $hashtable);
            $hashtable.put_2(JR.c('org::allbinary::game::score::remote::RemoteHighScoresData').getInstance_0().jf_CUSTOMER_USER_NAME, 'None');
            $hashtable.put_2(JR.c('org::allbinary::game::score::remote::RemoteHighScoresData').getInstance_0().jf_DISPLAY_NAME, $highScore.getName_0());
            $hashtable.put_2($gameInfoData.jf_SOFTWARE_INFORMATION, $remoteHighScores.getSoftwareInformation_0().toString_0());
            $hashtable.put_2($remoteHighScores.jf_ASCENDING, $remoteHighScores.getAscending_0().toString_0());
            my $displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
            $hashtable.put_2($displayInfoSingleton.jf_ORIENTATION, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().toStringb_1($displayInfoSingleton.isPortrait_0()));
            $hashtable.put_2(JR.c('org::allbinary::game::score::remote::RemoteHighScoresData').getInstance_0().jf_GAME_CONFIGURATION, JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().toString_0());
            $hashtable.put_2(JR.c('org::allbinary::game::score::remote::RemoteHighScoresData').getInstance_0().jf_SCORE, JR.c('java::lang::Long').toString_1($highScore.getScore_0()));
            if (JR.c('org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient').jsget_isOnline) {
                my $resultHashtable = JR.c('org::allbinary::game::score::remote::XmlRpcRemoteHighScoresClient').new.jinit_XmlRpcRemoteHighScoresClient_3($abeClientInformation, 'highscoresubmissionservicessl.php', 'HighScoreSubmissionService.process').get_2($hashtable, $!jf_noCrypt);
                $remoteHighScores.update_1($resultHashtable);
            }
            CATCH { default {
                my $jcaughtN70996 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70996, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70996;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_PROCESS, $e);
                } else {
                    JR.throw($jcaughtN70996);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessor', org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessor);

