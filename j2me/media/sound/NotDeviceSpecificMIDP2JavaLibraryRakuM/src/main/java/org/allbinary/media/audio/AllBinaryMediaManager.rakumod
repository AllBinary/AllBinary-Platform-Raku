# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryMediaManager;
my $jsf_AllBinaryMediaManager__THIS = 'AllBinaryMediaManagerNoMIPD2';

class org::allbinary::media::audio::AllBinaryMediaManager is java::lang::Object {

    submethod TWEAK() { $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryMediaManager;
        $jci_AllBinaryMediaManager = True;
    }
    method jsget_THIS() is rw { $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit; $jsf_AllBinaryMediaManager__THIS }

    method initFields_AllBinaryMediaManager() {
        self;
    }
    method jinit_AllBinaryMediaManager_0() {
        self.jinit_Object_0();
        self.initFields_AllBinaryMediaManager();
        self;
    }
    method isMuted_0() {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        return False;
    }
    method setMuted_1($aMuted is copy) {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
    }
    method update_0() {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        return True;
    }
    method init_1($soundsFactoryInterface is copy) {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonString = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $logUtil.putF_3($commonString.jf_START, $jsf_AllBinaryMediaManager__THIS, $commonString.jf_INIT);
        JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0().addNormalPortion_2(50, 'Media Manager');
        JR.c('org::allbinary::media::audio::Sounds').new.jinit_Sounds_1($soundsFactoryInterface).init_0();
    }
    method shutdown_1($soundsFactoryInterface is copy) {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        JR.c('org::allbinary::media::audio::Sounds').new.jinit_Sounds_1($soundsFactoryInterface).stopAll_0();
        JR.c('org::allbinary::media::audio::Sounds').new.jinit_Sounds_1($soundsFactoryInterface).closeAll_0();
        JR.c('org::allbinary::TsUtil').getInstance_0().gc_0();
    }
    method createPlayer_1($resource is copy) {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0().jf_SOUND)) {
            if ((JR.c('org::allbinary::TsUtil').getInstance_0().compareTo_2($resource, JR.c('javax::microedition::media::Manager').jsget_TONE_DEVICE_LOCATOR) == 0)) {
                return JR.c('javax::microedition::media::Manager').createPlayer_1($resource);
            } else {
                my $inputStream = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getResourceAsStream_1($resource);
                return JR.c('org::allbinary::MIDPUtil').getInstance_0().createPlayerFromInputStream_2($inputStream, JR.c('org::allbinary::audio::AudioContentTypeDataFactory').getInstance_0().jf_MIME_AUDIO_WAV.getName_0());
            }
        } else {
            return JR.c('org::allbinary::media::audio::NoPlayer').jsget_NO_PLAYER;
        }
    }
    method playTone_3($frequency is copy, $time is copy, $volume is copy) {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0().jf_SOUND)) {
            JR.c('javax::microedition::media::Manager').playTone_3($frequency, $time, $volume);
        }
    }
}


JR.register('org::allbinary::media::audio::AllBinaryMediaManager', org::allbinary::media::audio::AllBinaryMediaManager);

