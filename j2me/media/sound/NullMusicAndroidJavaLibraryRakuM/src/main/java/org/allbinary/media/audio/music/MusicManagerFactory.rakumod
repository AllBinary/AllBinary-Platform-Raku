# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
use v6.d;
need JR;
need java::lang::Object;
my $jci_MusicManagerFactory;

class org::allbinary::media::audio::music::MusicManagerFactory is java::lang::Object {

    submethod TWEAK() { $jci_MusicManagerFactory or org::allbinary::media::audio::music::MusicManagerFactory.jclinit; }

    method jclinit() {
        return if $jci_MusicManagerFactory;
        $jci_MusicManagerFactory = True;
    }

    method initFields_MusicManagerFactory() {
        self;
    }

    method jinit_MusicManagerFactory_0() {
        self.jinit_Object_0();
        self.initFields_MusicManagerFactory();
        self;
    }
    method createMusicManager_1($soundList is copy) {
        $jci_MusicManagerFactory or org::allbinary::media::audio::music::MusicManagerFactory.jclinit;
        return JR.c('org::allbinary::media::audio::music::MusicManager').new.jinit_MusicManager_2(JR.classOf('org::allbinary::media::audio::music::MusicService'), $soundList);
    }
}


JR.register('org::allbinary::media::audio::music::MusicManagerFactory', org::allbinary::media::audio::music::MusicManagerFactory);

