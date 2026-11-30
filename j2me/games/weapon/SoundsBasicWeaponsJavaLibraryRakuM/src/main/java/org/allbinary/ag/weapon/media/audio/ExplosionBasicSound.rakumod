# Generated Code Do Not Modify
# package org.allbinary.ag.weapon.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_ExplosionBasicSound;
my $jsf_ExplosionBasicSound__soundInterface = Any;

class org::allbinary::ag::weapon::media::audio::ExplosionBasicSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_ExplosionBasicSound or org::allbinary::ag::weapon::media::audio::ExplosionBasicSound.jclinit; }

    method jclinit() {
        return if $jci_ExplosionBasicSound;
        $jci_ExplosionBasicSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_ExplosionBasicSound__soundInterface = JR.c('org::allbinary::ag::weapon::media::audio::ExplosionBasicSound').new.jinit_ExplosionBasicSound_0();
    }
    method jsget_soundInterface() is rw { $jci_ExplosionBasicSound or org::allbinary::ag::weapon::media::audio::ExplosionBasicSound.jclinit; $jsf_ExplosionBasicSound__soundInterface }

    method initFields_ExplosionBasicSound() {
        self;
    }
    method jinit_ExplosionBasicSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/explosion.wav');
        self.initFields_ExplosionBasicSound();
        self;
    }
    method getInstance_0() {
        $jci_ExplosionBasicSound or org::allbinary::ag::weapon::media::audio::ExplosionBasicSound.jclinit;
        return $jsf_ExplosionBasicSound__soundInterface;
    }
}


JR.register('org::allbinary::ag::weapon::media::audio::ExplosionBasicSound', org::allbinary::ag::weapon::media::audio::ExplosionBasicSound);

