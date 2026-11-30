# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_UpgradeSound;
my $jsf_UpgradeSound__soundInterface = Any;

class org::allbinary::media::audio::UpgradeSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_UpgradeSound or org::allbinary::media::audio::UpgradeSound.jclinit; }

    method jclinit() {
        return if $jci_UpgradeSound;
        $jci_UpgradeSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_UpgradeSound__soundInterface = JR.c('org::allbinary::media::audio::UpgradeSound').new.jinit_UpgradeSound_0();
    }
    method jsget_soundInterface() is rw { $jci_UpgradeSound or org::allbinary::media::audio::UpgradeSound.jclinit; $jsf_UpgradeSound__soundInterface }

    method initFields_UpgradeSound() {
        self;
    }
    method jinit_UpgradeSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/upgrade.wav');
        self.initFields_UpgradeSound();
        self;
    }
    method getInstance_0() {
        $jci_UpgradeSound or org::allbinary::media::audio::UpgradeSound.jclinit;
        return $jsf_UpgradeSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::UpgradeSound', org::allbinary::media::audio::UpgradeSound);

