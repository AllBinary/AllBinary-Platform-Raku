# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_NullAudioFormat;
my $jsf_NullAudioFormat__NULL_AUDIO_FORMAT = Any;

class org::allbinary::media::audio::NullAudioFormat is java::lang::Object {

    submethod TWEAK() { $jci_NullAudioFormat or org::allbinary::media::audio::NullAudioFormat.jclinit; }

    method jclinit() {
        return if $jci_NullAudioFormat;
        $jci_NullAudioFormat = True;
        $jsf_NullAudioFormat__NULL_AUDIO_FORMAT = JR.c('javax::sound::sampled::AudioFormat').new.jinit_AudioFormat_7(JR.c('javax::sound::sampled::AudioFormat').jsget_Encoding.jf_PCM_UNSIGNED, JR.f32(0.0e0), 0, 0, 0, JR.f32(0.0e0), False);
    }
    method jsget_NULL_AUDIO_FORMAT() is rw { $jci_NullAudioFormat or org::allbinary::media::audio::NullAudioFormat.jclinit; $jsf_NullAudioFormat__NULL_AUDIO_FORMAT }

    method initFields_NullAudioFormat() {
        self;
    }

    method jinit_NullAudioFormat_0() {
        self.jinit_Object_0();
        self.initFields_NullAudioFormat();
        self;
    }
}


JR.register('org::allbinary::media::audio::NullAudioFormat', org::allbinary::media::audio::NullAudioFormat);

