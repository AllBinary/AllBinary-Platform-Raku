# Generated Code Do Not Modify
# package org.allbinary.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_AudioContentTypeDataFactory;
my $jsf_AudioContentTypeDataFactory__instance = Any;

class org::allbinary::audio::AudioContentTypeDataFactory is java::lang::Object {
    has $.jf_MIME_AUDIO_TONE is rw = Any;
    has $.jf_MIME_AUDIO_AMR is rw = Any;
    has $.jf_MIME_AUDIO_AMR_WB is rw = Any;
    has $.jf_MIME_AUDIO_WAV is rw = Any;
    has $.jf_MIME_AUDIO_MIDI is rw = Any;
    has $.jf_MIME_AUDIO_SP_MIDI is rw = Any;

    submethod TWEAK() { $jci_AudioContentTypeDataFactory or org::allbinary::audio::AudioContentTypeDataFactory.jclinit; }

    method jclinit() {
        return if $jci_AudioContentTypeDataFactory;
        $jci_AudioContentTypeDataFactory = True;
        $jsf_AudioContentTypeDataFactory__instance = JR.c('org::allbinary::audio::AudioContentTypeDataFactory').new.jinit_AudioContentTypeDataFactory_0();
    }
    method jsget_instance() is rw { $jci_AudioContentTypeDataFactory or org::allbinary::audio::AudioContentTypeDataFactory.jclinit; $jsf_AudioContentTypeDataFactory__instance }

    method initFields_AudioContentTypeDataFactory() {
        $!jf_MIME_AUDIO_TONE = JR.c('org::allbinary::audio::AudioContentTypeData').new.jinit_AudioContentTypeData_1('audio/x-tone-seq');
        $!jf_MIME_AUDIO_AMR = JR.c('org::allbinary::audio::AudioContentTypeData').new.jinit_AudioContentTypeData_1('audio/amr');
        $!jf_MIME_AUDIO_AMR_WB = JR.c('org::allbinary::audio::AudioContentTypeData').new.jinit_AudioContentTypeData_1('audio/amr-wb');
        $!jf_MIME_AUDIO_WAV = JR.c('org::allbinary::audio::AudioContentTypeData').new.jinit_AudioContentTypeData_1('audio/x-wav');
        $!jf_MIME_AUDIO_MIDI = JR.c('org::allbinary::audio::AudioContentTypeData').new.jinit_AudioContentTypeData_1('audio/midi');
        $!jf_MIME_AUDIO_SP_MIDI = JR.c('org::allbinary::audio::AudioContentTypeData').new.jinit_AudioContentTypeData_1('audio/sp-midi');
        self;
    }
    method getInstance_0() {
        $jci_AudioContentTypeDataFactory or org::allbinary::audio::AudioContentTypeDataFactory.jclinit;
        return $jsf_AudioContentTypeDataFactory__instance;
    }
    method jinit_AudioContentTypeDataFactory_0() {
        self.jinit_Object_0();
        self.initFields_AudioContentTypeDataFactory();
        self;
    }
}


JR.register('org::allbinary::audio::AudioContentTypeDataFactory', org::allbinary::audio::AudioContentTypeDataFactory);

