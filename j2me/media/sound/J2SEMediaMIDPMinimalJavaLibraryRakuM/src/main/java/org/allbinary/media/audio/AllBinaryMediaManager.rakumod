# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryMediaManager;
my $jsf_AllBinaryMediaManager__THIS = 'AllBinaryMediaManagerPC';
my $jsf_AllBinaryMediaManager__CREATE_PLAYER = 'createPlayer';

class org::allbinary::media::audio::AllBinaryMediaManager is java::lang::Object {

    submethod TWEAK() { $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryMediaManager;
        $jci_AllBinaryMediaManager = True;
    }
    method jsget_THIS() is rw { $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit; $jsf_AllBinaryMediaManager__THIS }
    method jsget_CREATE_PLAYER() is rw { $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit; $jsf_AllBinaryMediaManager__CREATE_PLAYER }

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
        if ($resource.startsWith_1(JR.c('javax::microedition::media::Manager').jsget_TONE_DEVICE_LOCATOR)) {
            return JR.c('org::allbinary::media::audio::AllBinaryMediaManager').createPlayerFromInputStream_2(JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_BYTE_ARRAY), JR.c('org::allbinary::audio::AudioContentTypeDataFactory').getInstance_0().jf_MIME_AUDIO_TONE.getName_0());
        } elsif (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0().jf_SOUND)) {
            {
                my $inputStream = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getResourceAsStream_1($resource);
                my $bufferedInputStream = JR.c('java::io::BufferedInputStream').new.jinit_BufferedInputStream_1($inputStream);
                return JR.c('org::allbinary::media::audio::PCClipWavPlayer').new.jinit_PCClipWavPlayer_1($bufferedInputStream);
                CATCH { default {
                    my $jcaughtN76892 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN76892, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN76892;
                my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
                my $commonString = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonString.jf_EXCEPTION, $jsf_AllBinaryMediaManager__THIS, $jsf_AllBinaryMediaManager__CREATE_PLAYER, $e);
                return JR.c('org::allbinary::media::audio::NoPlayer').jsget_NO_PLAYER;
                    } else {
                        JR.throw($jcaughtN76892);
                    }
                } }
            }
        } else {
            return JR.c('org::allbinary::media::audio::NoPlayer').jsget_NO_PLAYER;
        }
    }
    method createPlayerFromInputStream_2($stream is copy, $type is copy) {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        JR.throw(JR.c('javax::microedition::media::MediaException').new.jinit_MediaException_1('No Impl'));
    }
    method playTone_3($frequency is copy, $time is copy, $volume is copy) {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        JR.throw(JR.c('javax::microedition::media::MediaException').new.jinit_MediaException_1('No Impl'));
    }
    method isInitialized_0() {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        return True;
    }
}


JR.register('org::allbinary::media::audio::AllBinaryMediaManager', org::allbinary::media::audio::AllBinaryMediaManager);

