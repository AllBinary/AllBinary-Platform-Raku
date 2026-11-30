# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
use v6.d;
need JR;
need java::lang::Object;
need android::app::Service;
need org::allbinary::thread::ARunnable;
my $jci_BaseMusicService;
my $jci_BaseMusicService_MusicRunnable;

class org::allbinary::media::audio::music::BaseMusicService is android::app::Service {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_commonStateStrings is rw = Any;
    has $.jf_ALREADY_PLAYING is rw = Any;
    has $.jf_WAITING_FOR_MUSIC_TO_END is rw = Any;
    has $.jf_player is rw = Any;
    has $.jf_songId is rw = 0;
    has $.jf_leftVolume is rw = 0;
    has $.jf_rightVolume is rw = 0;

    submethod TWEAK() { $jci_BaseMusicService or org::allbinary::media::audio::music::BaseMusicService.jclinit; }

    method jclinit() {
        return if $jci_BaseMusicService;
        $jci_BaseMusicService = True;
        android::app::Service.jclinit;
    }

    method initFields_BaseMusicService() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_commonStateStrings = JR.c('org::allbinary::string::CommonStateStrings').getInstance_0();
        $!jf_ALREADY_PLAYING = 'This is one song per music service';
        $!jf_WAITING_FOR_MUSIC_TO_END = 'Waiting for music to end';
        $!jf_player = JR.c('org::allbinary::android::NullAndroidCanvas').jsget_NULL_MEDIA_PLAYER;
        $!jf_songId = JR.i32(-1);
        $!jf_leftVolume = JR.i32(-1);
        $!jf_rightVolume = JR.i32(-1);
        self;
    }

    method jinit_BaseMusicService_0() {
        self.jinit_Service_0();
        self.initFields_BaseMusicService();
        self;
    }
    method onBind_1($intent is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStateStrings.jf_BIND);
        return Any;
    }
    method onCreate_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStateStrings.jf_CREATE);
    }
    method onDestroy_0() {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStateStrings.jf_DESTROY);
        if ((!JR.same($!jf_player, JR.c('org::allbinary::android::NullAndroidCanvas').jsget_NULL_MEDIA_PLAYER))) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStateStrings.jf_PAUSE);
            $!jf_player.stop_0();
            $!jf_player.reset_0();
            $!jf_player.release_0();
        }
    }
    method pause_0() {
        if ((!JR.same($!jf_player, JR.c('org::allbinary::android::NullAndroidCanvas').jsget_NULL_MEDIA_PLAYER))) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStateStrings.jf_PAUSE);
            $!jf_player.pause_0();
        }
    }
    method resume_0() {
        if (((!JR.same($!jf_player, JR.c('org::allbinary::android::NullAndroidCanvas').jsget_NULL_MEDIA_PLAYER)) && (!$!jf_player.isPlaying_0()))) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStateStrings.jf_RESUME);
            $!jf_player.start_0();
        }
    }
    method start_0() {
        $!jf_player = JR.c('android::media::MediaPlayer').create_2(self, $!jf_songId);
        $!jf_player.setVolume_2(JR.f32(JR.ddiv((JR.f32($!jf_leftVolume)), JR.f32(100.0e0))), JR.f32(JR.ddiv((JR.f32($!jf_rightVolume)), JR.f32(100.0e0))));
        $!jf_player.setLooping_1(False);
        $!jf_player.start_0();
    }
    method onStart_2($intent is copy, $startid is copy) {
        self.onStartCommandIntent_1($intent);
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStateStrings.jf_START);
    }
    method onStartCommand_3($intent is copy, $flags is copy, $startId is copy) {
        self.onStartCommandIntent_1($intent);
        return JR.c('android::app::Service').jsget_START_STICKY;
    }
    method onStartCommandIntent_1($intent is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStateStrings.jf_ON_START_COMMAND);
        my $musicStrings = JR.c('org::allbinary::media::audio::music::MusicStrings').getInstance_0();
        if ((($intent).defined)) {
            my $command = $intent.getIntExtra_2($!jf_commonStateStrings.jf_ON_START_COMMAND, JR.i32(-1));
            $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_COMMAND_LABEL) ~ JR.str($command)), self, $!jf_commonStateStrings.jf_ON_START_COMMAND);
            if (($command == 1)) {
                self.pause_0();
                return;
            } elsif (($command == 2)) {
                self.resume_0();
                return;
            } else {
                $!jf_songId = $intent.getIntExtra_2($musicStrings.jf_SONG_EXTRA, JR.i32(-1));
                $!jf_leftVolume = $intent.getIntExtra_2($musicStrings.jf_LEFT_VOLUME, JR.i32(-1));
                $!jf_rightVolume = $intent.getIntExtra_2($musicStrings.jf_RIGHT_VOLUME, JR.i32(-1));
            }
        } else {
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_1('Started service without intent'));
        }
        if (($!jf_songId != JR.i32(-1))) {
            JR.c('java::lang::System').gc_0();
            if (((!JR.same($!jf_player, JR.c('org::allbinary::android::NullAndroidCanvas').jsget_NULL_MEDIA_PLAYER)) && $!jf_player.isPlaying_0())) {
                my $player = $!jf_player;
                $!jf_logUtil.putF_3($!jf_ALREADY_PLAYING, self, $!jf_commonStateStrings.jf_ON_START_COMMAND);
                my $runnable = JR.c('org::allbinary::media::audio::music::BaseMusicService_MusicRunnable').new.jinit_BaseMusicService_MusicRunnable_3(self, $player, $intent);
                my $thread = JR.c('java::lang::Thread').new.jinit_Thread_1($runnable);
                $thread.start_0();
                return;
            }
            self.start_0();
        }
    }
}

class org::allbinary::media::audio::music::BaseMusicService_MusicRunnable is org::allbinary::thread::ARunnable {
    has $.jf_baseMusicService is rw = Any;
    has $.jf_player is rw = Any;
    has $.jf_intent is rw = Any;

    submethod TWEAK() { $jci_BaseMusicService_MusicRunnable or org::allbinary::media::audio::music::BaseMusicService_MusicRunnable.jclinit; }

    method jclinit() {
        return if $jci_BaseMusicService_MusicRunnable;
        $jci_BaseMusicService_MusicRunnable = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_BaseMusicService_MusicRunnable() {
        self;
    }
        method jinit_BaseMusicService_MusicRunnable_3($baseMusicService is copy, $player is copy, $intent is copy) {
            self.jinit_ARunnable_0();
            self.initFields_BaseMusicService_MusicRunnable();
            $!jf_baseMusicService = $baseMusicService;
            $!jf_player = $player;
            $!jf_intent = $intent;
            self;
        }
        method run_0() {
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            my $commonStateStrings = JR.c('org::allbinary::string::CommonStateStrings').getInstance_0();
            {
                while ($!jf_player.isPlaying_0()) {
                    $logUtil.putF_3($!jf_baseMusicService.jf_WAITING_FOR_MUSIC_TO_END, self, $commonStateStrings.jf_ON_START_COMMAND);
                    JR.c('java::lang::Thread').sleep_1(1200);
                }
                $!jf_baseMusicService.onStartCommandIntent_1($!jf_intent);
                CATCH { default {
                    my $jcaughtN73557 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN73557, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN73557;
                $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStateStrings.jf_ON_START_COMMAND, $e);
                    } else {
                        JR.throw($jcaughtN73557);
                    }
                } }
            }
        }
}


JR.register('org::allbinary::media::audio::music::BaseMusicService', org::allbinary::media::audio::music::BaseMusicService);
JR.register('org::allbinary::media::audio::music::BaseMusicService_MusicRunnable', org::allbinary::media::audio::music::BaseMusicService_MusicRunnable);

