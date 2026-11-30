# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinaryMediaManager;
my $jsf_AllBinaryMediaManager__THIS = 'AllBinaryMediaManagerAndroid';
my $jsf_AllBinaryMediaManager__mostUsedTotal = 0;

class org::allbinary::media::audio::AllBinaryMediaManager is java::lang::Object {

    submethod TWEAK() { $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryMediaManager;
        $jci_AllBinaryMediaManager = True;
    }
    method jsget_THIS() is rw { $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit; $jsf_AllBinaryMediaManager__THIS }
    method jsget_mostUsedTotal() is rw { $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit; $jsf_AllBinaryMediaManager__mostUsedTotal }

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
        JR.c('org::allbinary::media::audio::AllBinaryMediaManager').shutdown_1($soundsFactoryInterface);
        JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0().addNormalPortion_2(50, 'Media Manager');
        JR.c('org::allbinary::TsUtil').getInstance_0().gc_0();
        JR.c('org::allbinary::media::audio::Sounds').new.jinit_Sounds_1($soundsFactoryInterface).init_0();
        $logUtil.putF_3($commonString.jf_END, $jsf_AllBinaryMediaManager__THIS, $commonString.jf_INIT);
    }
    method shutdown_1($soundsFactoryInterface is copy) {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonString = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $logUtil.putF_3($commonString.jf_START, $jsf_AllBinaryMediaManager__THIS, 'shutdown');
        if ($soundsFactoryInterface.isInitialized_0()) {
            JR.c('org::allbinary::media::audio::Sounds').new.jinit_Sounds_1($soundsFactoryInterface).stopAll_0();
            my $soundInterfaceArray = $soundsFactoryInterface.getSoundInterfaceArray_0();
            my $player = Any;
            my $player2 = Any;
            my $androidMediaPlayerWrapper = Any;
            {
                my $i = 0;
                loop (; ($i < $soundInterfaceArray.elems); JR.inc('INT', $i, 1)) {
                if ((($soundInterfaceArray[$i]).defined)) {
                    $player = $soundInterfaceArray[$i].getPlayerP_0();
                    if ((($player).defined)) {
                        $player2 = ($player).getPlayerP_0();
                        if (JR.instanceOf($player2, JR.c('org::allbinary::media::audio::AndroidMediaPlayerWrapper'))) {
                            $androidMediaPlayerWrapper = $player2;
                            JR.c('org::allbinary::media::audio::MediaPlayerUtil').getInstance_0().waitForMediaPlayer_1($androidMediaPlayerWrapper.getMediaPlayer_0());
                        } else {
                            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Unknown Property Player: ') ~ JR.s(JR.getClass($player).getName_0()))));
                        }
                    }
                }
            }
            }
            JR.c('org::allbinary::media::audio::Sounds').new.jinit_Sounds_1($soundsFactoryInterface).closeAll_0();
            JR.c('org::allbinary::TsUtil').getInstance_0().gc_0();
            $soundsFactoryInterface.setInitialized_1(False);
            $jsf_AllBinaryMediaManager__mostUsedTotal = 0;
        }
        $logUtil.putF_3($commonString.jf_START, $jsf_AllBinaryMediaManager__THIS, 'shutdown');
    }
    method createPlayer_1($resource is copy) {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        JR.inc('INT', $jsf_AllBinaryMediaManager__mostUsedTotal, 1);
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1(JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0().jf_SOUND)) {
            {
                return JR.c('org::allbinary::media::audio::AndroidMediaPlayerWrapper').new.jinit_AndroidMediaPlayerWrapper_1($resource);
                CATCH { default {
                    my $jcaughtN77132 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN77132, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN77132;
                $logUtil.put_4((JR.s((JR.s('Could not create AndroidMediaPlayerWrapper using NoPlayer at ') ~ JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_TOTAL_LABEL))) ~ JR.str($jsf_AllBinaryMediaManager__mostUsedTotal)), $jsf_AllBinaryMediaManager__THIS, 'createPlayer', $e);
                return JR.c('org::allbinary::media::audio::NoPlayer').jsget_NO_PLAYER;
                    } else {
                        JR.throw($jcaughtN77132);
                    }
                } }
            }
        } else {
            return JR.c('org::allbinary::media::audio::NoPlayer').jsget_NO_PLAYER;
        }
    }
    method createPlayerFromInputStream_2($stream is copy, $type is copy) {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        JR.throw(JR.c('javax::microedition::media::MediaException').new.jinit_MediaException_1('No Input Stream Player'));
    }
    method playTone_3($frequency is copy, $time is copy, $volume is copy) {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        JR.throw(JR.c('javax::microedition::media::MediaException').new.jinit_MediaException_1('No Tone Player'));
    }
    method isInitialized_0() {
        $jci_AllBinaryMediaManager or org::allbinary::media::audio::AllBinaryMediaManager.jclinit;
        return True;
    }
}


JR.register('org::allbinary::media::audio::AllBinaryMediaManager', org::allbinary::media::audio::AllBinaryMediaManager);

