# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::BasicPlayer;
my $jci_AndroidMediaPlayerWrapper;
my $jsf_AndroidMediaPlayerWrapper__NULL_ANDROID_MEDIA_PLAYER_WRAPPER = Any;

class org::allbinary::media::audio::AndroidMediaPlayerWrapper is org::allbinary::media::audio::BasicPlayer {
    has $.jf_logUtil is rw = Any;
    has $.jf_mediaPlayer is rw = Any;

    submethod TWEAK() { $jci_AndroidMediaPlayerWrapper or org::allbinary::media::audio::AndroidMediaPlayerWrapper.jclinit; }

    method jclinit() {
        return if $jci_AndroidMediaPlayerWrapper;
        $jci_AndroidMediaPlayerWrapper = True;
        org::allbinary::media::audio::BasicPlayer.jclinit;
        $jsf_AndroidMediaPlayerWrapper__NULL_ANDROID_MEDIA_PLAYER_WRAPPER = JR.c('org::allbinary::media::audio::AndroidMediaPlayerWrapper').createPlayerWrapper_0();
    }
    method jsget_NULL_ANDROID_MEDIA_PLAYER_WRAPPER() is rw { $jci_AndroidMediaPlayerWrapper or org::allbinary::media::audio::AndroidMediaPlayerWrapper.jclinit; $jsf_AndroidMediaPlayerWrapper__NULL_ANDROID_MEDIA_PLAYER_WRAPPER }

    method initFields_AndroidMediaPlayerWrapper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_mediaPlayer = JR.c('org::allbinary::android::NullAndroidCanvas').jsget_NULL_MEDIA_PLAYER;
        self;
    }
    method createPlayerWrapper_0() {
        $jci_AndroidMediaPlayerWrapper or org::allbinary::media::audio::AndroidMediaPlayerWrapper.jclinit;
        {
            return JR.c('org::allbinary::media::audio::AndroidMediaPlayerWrapper').new.jinit_AndroidMediaPlayerWrapper_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            CATCH { default {
                my $jcaughtN73201 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73201, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73201;
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                } else {
                    JR.throw($jcaughtN73201);
                }
            } }
        }
    }
    method jinit_AndroidMediaPlayerWrapper_1($resource is copy) {
        self.jinit_BasicPlayer_0();
        self.initFields_AndroidMediaPlayerWrapper();
        {
            if ((JR.same($resource, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING))) {
            } else {
                my $resourceUtil = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0();
                my $mediaPlayer = JR.c('android::media::MediaPlayer').create_2($resourceUtil.getContext_0(), $resourceUtil.getResourceId_1($resource).intValue_0());
                if ((!($mediaPlayer).defined)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Failed to create media player for: ').append_1($resource).append_1(' with id: ').append_1($resourceUtil.getResourceId_1($resource).toString_0()).toString_0()));
                }
                self.setMediaPlayer_1($mediaPlayer);
                $!jf_mediaPlayer.setLooping_1(False);
            }
            CATCH { default {
                my $jcaughtN73490 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73490, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73490;
            $!jf_logUtil.put_4((JR.s(self.jf_commonStrings.jf_EXCEPTION_LABEL) ~ JR.s($resource)), self, self.jf_commonStrings.jf_CONSTRUCTOR, $e);
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN73490);
                }
            } }
        }
        self;
    }
    method setLoopCount_1($count is copy) {
        self.org::allbinary::media::audio::BasicPlayer::setLoopCount_1($count);
        if (((!JR.same($!jf_mediaPlayer, JR.c('org::allbinary::android::NullAndroidCanvas').jsget_NULL_MEDIA_PLAYER)) && (($!jf_mediaPlayer).defined))) {
            if (($count == 0)) {
                $!jf_mediaPlayer.setLooping_1(False);
            } else {
            }
        }
    }
    method addPlayerListener_1($playerListener is copy) {
        self.org::allbinary::media::audio::BasicPlayer::addPlayerListener_1($playerListener);
    }
    method removePlayerListener_1($playerListener is copy) {
        self.org::allbinary::media::audio::BasicPlayer::removePlayerListener_1($playerListener);
    }
    method getState_0() {
        if ($!jf_mediaPlayer.isPlaying_0()) {
            return JR.c('javax::microedition::media::Player_jstatics').jsget_STARTED;
        } else {
            return JR.c('javax::microedition::media::Player_jstatics').jsget_PREFETCHED;
        }
    }
    method close_0() {
        {
            $!jf_mediaPlayer.release_0();
            $!jf_mediaPlayer = JR.c('org::allbinary::android::NullAndroidCanvas').jsget_NULL_MEDIA_PLAYER;
            CATCH { default {
                my $jcaughtN74607 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74607, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74607;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CLOSE, $e);
                } else {
                    JR.throw($jcaughtN74607);
                }
            } }
        }
    }
    method start_0() {
        {
            if ($!jf_mediaPlayer.isPlaying_0()) {
                $!jf_mediaPlayer.pause_0();
                $!jf_mediaPlayer.seekTo_1(0);
            }
            $!jf_mediaPlayer.start_0();
            self.org::allbinary::media::audio::BasicPlayer::start_0();
            CATCH { default {
                my $jcaughtN74819 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74819, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74819;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_START_METHOD_NAME, $e);
                } else {
                    JR.throw($jcaughtN74819);
                }
            } }
        }
    }
    method stop_0() {
        {
            $!jf_mediaPlayer.stop_0();
            $!jf_mediaPlayer.prepare_0();
            self.org::allbinary::media::audio::BasicPlayer::stop_0();
            CATCH { default {
                my $jcaughtN75116 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75116, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75116;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'stop', $e);
                } else {
                    JR.throw($jcaughtN75116);
                }
            } }
        }
    }
    method update_1($event is copy) {
        $!jf_logUtil.putF_3((JR.s('LineEvent: ') ~ JR.s($event)), self, self.jf_commonStrings.jf_UPDATE);
        my $size = self.jf_listenersList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $listener = self.jf_listenersList.jf_objectArray[$index];
            $listener.playerUpdate_3(self, $event, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
        }
        }
    }
    method setVolume_2($leftVolume is copy, $rightVolume is copy) {
        $!jf_mediaPlayer.setVolume_2(JR.f32(JR.ddiv((JR.f32($leftVolume)), JR.f32(100.0e0))), JR.f32(JR.ddiv((JR.f32($rightVolume)), JR.f32(100.0e0))));
    }
    method getDuration_0() {
        return JR.d2l($!jf_mediaPlayer.getDuration_0());
    }
    method setMediaPlayer_1($mediaPlayer is copy) {
        $!jf_mediaPlayer = $mediaPlayer;
    }
    method getMediaPlayer_0() {
        return $!jf_mediaPlayer;
    }
}


JR.register('org::allbinary::media::audio::AndroidMediaPlayerWrapper', org::allbinary::media::audio::AndroidMediaPlayerWrapper);

