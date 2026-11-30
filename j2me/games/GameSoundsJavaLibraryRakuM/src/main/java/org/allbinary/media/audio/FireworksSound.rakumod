# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_FireworksSound;
my $jsf_FireworksSound__soundInterface = Any;

class org::allbinary::media::audio::FireworksSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_FireworksSound or org::allbinary::media::audio::FireworksSound.jclinit; }

    method jclinit() {
        return if $jci_FireworksSound;
        $jci_FireworksSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_FireworksSound__soundInterface = JR.c('org::allbinary::media::audio::FireworksSound').new.jinit_FireworksSound_0();
    }
    method jsget_soundInterface() is rw { $jci_FireworksSound or org::allbinary::media::audio::FireworksSound.jclinit; $jsf_FireworksSound__soundInterface }

    method initFields_FireworksSound() {
        self;
    }
    method jinit_FireworksSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/fireworks.wav');
        self.initFields_FireworksSound();
        self;
    }
    method getInstance_0() {
        $jci_FireworksSound or org::allbinary::media::audio::FireworksSound.jclinit;
        return $jsf_FireworksSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::FireworksSound', org::allbinary::media::audio::FireworksSound);

