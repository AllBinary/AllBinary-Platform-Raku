# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::Sound;
my $jci_CompositeSound;

class org::allbinary::media::audio::CompositeSound is org::allbinary::media::audio::Sound {

    submethod TWEAK() { $jci_CompositeSound or org::allbinary::media::audio::CompositeSound.jclinit; }

    method jclinit() {
        return if $jci_CompositeSound;
        $jci_CompositeSound = True;
        org::allbinary::media::audio::Sound.jclinit;
    }

    method initFields_CompositeSound() {
        self;
    }
    method jinit_CompositeSound_1($resource is copy) {
        self.jinit_Sound_1($resource);
        self.initFields_CompositeSound();
        self;
    }
    method init_0() {
        self.setPlayerP_1(JR.c('org::allbinary::media::audio::PlayerComposite').new.jinit_PlayerComposite_2(JR.c('org::allbinary::media::audio::AllBinaryMediaManager').createPlayer_1(self.getResource_0()), 570));
    }
}


JR.register('org::allbinary::media::audio::CompositeSound', org::allbinary::media::audio::CompositeSound);

