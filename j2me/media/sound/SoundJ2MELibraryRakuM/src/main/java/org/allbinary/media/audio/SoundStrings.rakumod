# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
my $jci_SoundStrings;
my $jsf_SoundStrings__instance = Any;

class org::allbinary::media::audio::SoundStrings is java::lang::Object {
    has $.jf_STOP_ALL is rw = Any;
    has $.jf_CLOSE_ALL is rw = Any;
    has $.jf_SOUND is rw = Any;
    has $.jf_INIT_SOUND is rw = Any;
    has $.jf_STOPPING_SOUND is rw = Any;
    has $.jf_CLOSING_SOUND is rw = Any;

    submethod TWEAK() { $jci_SoundStrings or org::allbinary::media::audio::SoundStrings.jclinit; }

    method jclinit() {
        return if $jci_SoundStrings;
        $jci_SoundStrings = True;
        $jsf_SoundStrings__instance = JR.c('org::allbinary::media::audio::SoundStrings').new.jinit_SoundStrings_0();
    }
    method jsget_instance() is rw { $jci_SoundStrings or org::allbinary::media::audio::SoundStrings.jclinit; $jsf_SoundStrings__instance }

    method initFields_SoundStrings() {
        $!jf_STOP_ALL = 'stopAll';
        $!jf_CLOSE_ALL = 'closeAll';
        $!jf_SOUND = ' Sound: ';
        $!jf_INIT_SOUND = 'Initializing Sound: ';
        $!jf_STOPPING_SOUND = 'Stopping Sound: ';
        $!jf_CLOSING_SOUND = 'Closing Sound: ';
        self;
    }

    method jinit_SoundStrings_0() {
        self.jinit_Object_0();
        self.initFields_SoundStrings();
        self;
    }
    method getInstance_0() {
        $jci_SoundStrings or org::allbinary::media::audio::SoundStrings.jclinit;
        return $jsf_SoundStrings__instance;
    }
}


JR.register('org::allbinary::media::audio::SoundStrings', org::allbinary::media::audio::SoundStrings);

