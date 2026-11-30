# Generated Code Do Not Modify
# package org.allbinary.ag.weapon.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_DropWeaponSound;
my $jsf_DropWeaponSound__soundInterface = Any;

class org::allbinary::ag::weapon::media::audio::DropWeaponSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_DropWeaponSound or org::allbinary::ag::weapon::media::audio::DropWeaponSound.jclinit; }

    method jclinit() {
        return if $jci_DropWeaponSound;
        $jci_DropWeaponSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_DropWeaponSound__soundInterface = JR.c('org::allbinary::ag::weapon::media::audio::DropWeaponSound').new.jinit_DropWeaponSound_0();
    }
    method jsget_soundInterface() is rw { $jci_DropWeaponSound or org::allbinary::ag::weapon::media::audio::DropWeaponSound.jclinit; $jsf_DropWeaponSound__soundInterface }

    method initFields_DropWeaponSound() {
        self;
    }
    method jinit_DropWeaponSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/mine.wav');
        self.initFields_DropWeaponSound();
        self;
    }
    method getInstance_0() {
        $jci_DropWeaponSound or org::allbinary::ag::weapon::media::audio::DropWeaponSound.jclinit;
        return $jsf_DropWeaponSound__soundInterface;
    }
}


JR.register('org::allbinary::ag::weapon::media::audio::DropWeaponSound', org::allbinary::ag::weapon::media::audio::DropWeaponSound);

