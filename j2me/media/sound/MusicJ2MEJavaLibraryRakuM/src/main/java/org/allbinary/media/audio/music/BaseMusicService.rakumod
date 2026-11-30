# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
use v6.d;
need JR;
need java::lang::Object;
my $jci_BaseMusicService;

class org::allbinary::media::audio::music::BaseMusicService is java::lang::Object {

    submethod TWEAK() { $jci_BaseMusicService or org::allbinary::media::audio::music::BaseMusicService.jclinit; }

    method jclinit() {
        return if $jci_BaseMusicService;
        $jci_BaseMusicService = True;
    }

    method initFields_BaseMusicService() {
        self;
    }

    method jinit_BaseMusicService_0() {
        self.jinit_Object_0();
        self.initFields_BaseMusicService();
        self;
    }
}


JR.register('org::allbinary::media::audio::music::BaseMusicService', org::allbinary::media::audio::music::BaseMusicService);

