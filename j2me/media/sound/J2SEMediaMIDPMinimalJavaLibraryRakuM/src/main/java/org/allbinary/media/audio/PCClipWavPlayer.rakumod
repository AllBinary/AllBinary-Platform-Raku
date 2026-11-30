# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::BasicPlayer;
need javax::sound::sampled::LineListener;
need org::allbinary::thread::ARunnable;
need org::allbinary::thread::ARunnable;
need org::allbinary::thread::ARunnable;
my $jci_PCClipWavPlayer;
my $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1;
my $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1;
my $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1;

class org::allbinary::media::audio::PCClipWavPlayer is org::allbinary::media::audio::BasicPlayer does javax::sound::sampled::LineListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_audioInputStream is rw = Any;
    has $.jf_clip is rw = Any;

    submethod TWEAK() { $jci_PCClipWavPlayer or org::allbinary::media::audio::PCClipWavPlayer.jclinit; }

    method jclinit() {
        return if $jci_PCClipWavPlayer;
        $jci_PCClipWavPlayer = True;
        org::allbinary::media::audio::BasicPlayer.jclinit;
    }

    method initFields_PCClipWavPlayer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PCClipWavPlayer_1($inputStream is copy) {
        self.jinit_BasicPlayer_0();
        self.initFields_PCClipWavPlayer();
        my $audioInputStream = JR.c('javax::sound::sampled::AudioInputStream').new.jinit_AudioInputStream_3(JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_BYTE_ARRAY), JR.c('org::allbinary::media::audio::NullAudioFormat').jsget_NULL_AUDIO_FORMAT, 0);
        my $clip = JR.c('org::allbinary::media::audio::NullClip').new.jinit_NullClip_0();
        {
            $audioInputStream = JR.c('javax::sound::sampled::AudioSystem').getAudioInputStream_1($inputStream);
            $clip = self.create_1($audioInputStream);
            if ((!($clip).defined)) {
                $!jf_logUtil.put_4('Clip was null', self, self.jf_commonStrings.jf_CONSTRUCTOR, JR.c('java::lang::Exception').new.jinit_Exception_0());
                JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
            }
            CATCH { default {
                my $jcaughtN83028 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83028, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83028;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN83028);
                }
            } }
        }
        $!jf_audioInputStream = $audioInputStream;
        $!jf_clip = $clip;
        self;
    }
    method close_0() {
        JR.c('org::allbinary::thread::MusicThreadPool').getInstance_0().runTask_1(JR.c('org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_close_1').new.jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_1(self));
    }
    method close2_0() {
        $!jf_clip.drain_0();
        $!jf_clip.flush_0();
        $!jf_clip.close_0();
    }
    method getContentType_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method start_0() {
        JR.c('org::allbinary::thread::MusicThreadPool').getInstance_0().runTask_1(JR.c('org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_start_1').new.jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_1(self));
    }
    method start2_0() {
        $!jf_clip.setFramePosition_1(0);
        $!jf_clip.loop_1(self.getLoopCount_0());
        $!jf_clip.start_0();
        self.org::allbinary::media::audio::BasicPlayer::start_0();
    }
    method create_1($audioInputStream is copy) {
        my $clip = JR.c('javax::sound::sampled::AudioSystem').getClip_0();
        $clip.addLineListener_1(self);
        $clip.open_1($audioInputStream);
        return $clip;
    }
    method stop_0() {
        JR.c('org::allbinary::thread::MusicThreadPool').getInstance_0().runTask_1(JR.c('org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1').new.jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_1(self));
    }
    method stop2_0() {
        $!jf_clip.stop_0();
        self.org::allbinary::media::audio::BasicPlayer::stop_0();
    }
    method getControl_1($controlType is copy) {
        return JR.c('org::allbinary::media::audio::NullControl').new.jinit_NullControl_0();
    }
    method getControls_0() {
        return JR.newArray(0, Any);
    }
    method setVolume_2($leftVolume is copy, $rightVolume is copy) {
        self.setVolumeF_1(JR.f32(JR.ddiv((JR.f32($leftVolume)), JR.f32(100.0e0))));
    }
    method getVolume_0() {
        my $masterGainFloatControl = $!jf_clip.getControl_1(JR.c('javax::sound::sampled::FloatControl').jsget_Type.jf_MASTER_GAIN);
        return JR.f32(JR.c('java::lang::Math').pow_2(JR.f32(10.0e0), JR.ddiv($masterGainFloatControl.getValue_0(), JR.f32(20.0e0))));
    }
    method setVolumeF_1($volume is copy) {
        if ((($volume < JR.f32(0.0e0)) || ($volume > JR.f32(1.0e0)))) {
            JR.throw(JR.c('java::lang::IllegalArgumentException').new.jinit_IllegalArgumentException_1((JR.s('Volume: ') ~ JR.floatString($volume))));
        }
        my $masterGainFloatControl = $!jf_clip.getControl_1(JR.c('javax::sound::sampled::FloatControl').jsget_Type.jf_MASTER_GAIN);
        $masterGainFloatControl.setValue_1(JR.f32(JR.f32(20.0e0) * JR.f32(JR.c('java::lang::Math').log10_1($volume))));
    }
    method getDuration_0() {
        return JR.ldiv($!jf_clip.getMicrosecondLength_0(), 1000);
    }
    method update_1($event is copy) {
        if ($event.getType_0().equals_1(JR.c('javax::sound::sampled::LineEvent').jsget_Type.jf_STOP)) {
            my $size = self.jf_listenersList.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $listener = self.jf_listenersList.get_1($size);
                $listener.playerUpdate_3(self, JR.c('javax::microedition::media::PlayerListener_jstatics').jsget_END_OF_MEDIA, Any);
            }
            }
        }
    }
}

class org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_close_1 is org::allbinary::thread::ARunnable {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1 or org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_close_1.jclinit; }

    method jclinit() {
        return if $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1;
        $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1 = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1() {
        self;
    }
        method jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_1($jouter is copy) {
            self.jinit_ARunnable_0();
            self.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1();
            $!jf_jouter = $jouter;
            self;
        }
        method run_0() {
            {
                $!jf_jouter.close2_0();
                CATCH { default {
                    my $jcaughtN85566 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN85566, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN85566;
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
                    } else {
                        JR.throw($jcaughtN85566);
                    }
                } }
            }
        }
}

class org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_start_1 is org::allbinary::thread::ARunnable {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1 or org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_start_1.jclinit; }

    method jclinit() {
        return if $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1;
        $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1 = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1() {
        self;
    }
        method jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_1($jouter is copy) {
            self.jinit_ARunnable_0();
            self.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1();
            $!jf_jouter = $jouter;
            self;
        }
        method run_0() {
            {
                $!jf_jouter.start2_0();
                CATCH { default {
                    my $jcaughtN85838 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN85838, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN85838;
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
                    } else {
                        JR.throw($jcaughtN85838);
                    }
                } }
            }
        }
}

class org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1 is org::allbinary::thread::ARunnable {
    has $.jf_jouter is rw = Any;

    submethod TWEAK() { $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1 or org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1.jclinit; }

    method jclinit() {
        return if $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1;
        $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1 = True;
        org::allbinary::thread::ARunnable.jclinit;
    }

    method initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1() {
        self;
    }
        method jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_1($jouter is copy) {
            self.jinit_ARunnable_0();
            self.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1();
            $!jf_jouter = $jouter;
            self;
        }
        method run_0() {
            {
                $!jf_jouter.stop2_0();
                CATCH { default {
                    my $jcaughtN86110 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN86110, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN86110;
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
                    } else {
                        JR.throw($jcaughtN86110);
                    }
                } }
            }
        }
}


JR.register('org::allbinary::media::audio::PCClipWavPlayer', org::allbinary::media::audio::PCClipWavPlayer);
JR.register('org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_close_1', org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_close_1);
JR.register('org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_start_1', org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_start_1);
JR.register('org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1', org::allbinary::media::audio::PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1);

