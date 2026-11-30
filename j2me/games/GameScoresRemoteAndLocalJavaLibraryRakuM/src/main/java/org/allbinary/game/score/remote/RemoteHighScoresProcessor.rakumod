# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::score::remote::RemoteHighScoresProcessorInterface;
my $jci_RemoteHighScoresProcessor;

class org::allbinary::game::score::remote::RemoteHighScoresProcessor is java::lang::Object does org::allbinary::game::score::remote::RemoteHighScoresProcessorInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_noCrypt is rw = Any;

    submethod TWEAK() { $jci_RemoteHighScoresProcessor or org::allbinary::game::score::remote::RemoteHighScoresProcessor.jclinit; }

    method jclinit() {
        return if $jci_RemoteHighScoresProcessor;
        $jci_RemoteHighScoresProcessor = True;
    }

    method initFields_RemoteHighScoresProcessor() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_noCrypt = JR.c('org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt').new.jinit_NoCrypt_0();
        self;
    }
    method jinit_RemoteHighScoresProcessor_0() {
        self.jinit_Object_0();
        self.initFields_RemoteHighScoresProcessor();
        self;
    }
    method process_3($remoteHighScores is copy, $abeClientInformation is copy, $gameInfo is copy) {
        $!jf_logUtil.putF_3('Begin Remote HighScores Retrieval', self, $!jf_commonStrings.jf_PROCESS);
        my $gameInfoData = JR.c('org::allbinary::game::GameInfoData').getInstance_0();
        my $hashtable = $abeClientInformation.toHashtable_0();
        JR.c('org::allbinary::util::HashtableUtil').getInstance_0().putAll_2($gameInfo.toHashtable_0(), $hashtable);
        $hashtable.put_2($gameInfoData.jf_SOFTWARE_INFORMATION, $remoteHighScores.getSoftwareInformation_0().toString_0());
        $hashtable.put_2($remoteHighScores.jf_ASCENDING, $remoteHighScores.getAscending_0().toString_0());
        my $displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $hashtable.put_2($displayInfoSingleton.jf_ORIENTATION, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().toStringb_1($displayInfoSingleton.isPortrait_0()));
        $hashtable.put_2(JR.c('org::allbinary::game::score::remote::RemoteHighScoresData').getInstance_0().jf_GAME_CONFIGURATION, JR.c('org::allbinary::game::configuration::GameConfigurationCentral').getInstance_0().toString_0());
        if (JR.c('org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient').jsget_isOnline) {
            my $resultHashtable = JR.c('org::allbinary::game::score::remote::XmlRpcRemoteHighScoresClient').new.jinit_XmlRpcRemoteHighScoresClient_3($abeClientInformation, 'highscoresservicessl.php', 'HighScoresService.process').get_2($hashtable, $!jf_noCrypt);
            $remoteHighScores.update_1($resultHashtable);
        }
    }
}


JR.register('org::allbinary::game::score::remote::RemoteHighScoresProcessor', org::allbinary::game::score::remote::RemoteHighScoresProcessor);

