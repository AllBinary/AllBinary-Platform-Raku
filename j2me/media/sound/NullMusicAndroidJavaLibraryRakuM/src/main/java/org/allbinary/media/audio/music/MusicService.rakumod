# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::music::BaseMusicService;
my $jci_MusicService;

class org::allbinary::media::audio::music::MusicService is org::allbinary::media::audio::music::BaseMusicService {

    submethod TWEAK() { $jci_MusicService or org::allbinary::media::audio::music::MusicService.jclinit; }

    method jclinit() {
        return if $jci_MusicService;
        $jci_MusicService = True;
        org::allbinary::media::audio::music::BaseMusicService.jclinit;
    }

    method initFields_MusicService() {
        self;
    }

    method jinit_MusicService_0() {
        self.jinit_BaseMusicService_0();
        self.initFields_MusicService();
        self;
    }
}


JR.register('org::allbinary::media::audio::music::MusicService', org::allbinary::media::audio::music::MusicService);

