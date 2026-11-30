# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
use v6.d;
need JR;
need java::lang::Object;
my $jci_MusicStrings;
my $jsf_MusicStrings__instance = Any;

class org::allbinary::media::audio::music::MusicStrings is java::lang::Object {
    has $.jf_SONG_EXTRA is rw = Any;
    has $.jf_LEFT_VOLUME is rw = Any;
    has $.jf_RIGHT_VOLUME is rw = Any;

    submethod TWEAK() { $jci_MusicStrings or org::allbinary::media::audio::music::MusicStrings.jclinit; }

    method jclinit() {
        return if $jci_MusicStrings;
        $jci_MusicStrings = True;
        $jsf_MusicStrings__instance = JR.c('org::allbinary::media::audio::music::MusicStrings').new.jinit_MusicStrings_0();
    }
    method jsget_instance() is rw { $jci_MusicStrings or org::allbinary::media::audio::music::MusicStrings.jclinit; $jsf_MusicStrings__instance }

    method initFields_MusicStrings() {
        $!jf_SONG_EXTRA = 'SONG';
        $!jf_LEFT_VOLUME = 'LEFT_VOLUME';
        $!jf_RIGHT_VOLUME = 'RIGHT_VOLUME';
        self;
    }

    method jinit_MusicStrings_0() {
        self.jinit_Object_0();
        self.initFields_MusicStrings();
        self;
    }
    method getInstance_0() {
        $jci_MusicStrings or org::allbinary::media::audio::music::MusicStrings.jclinit;
        return $jsf_MusicStrings__instance;
    }
}


JR.register('org::allbinary::media::audio::music::MusicStrings', org::allbinary::media::audio::music::MusicStrings);

