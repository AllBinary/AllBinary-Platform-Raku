# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_DowngradeSound;
my $jsf_DowngradeSound__soundInterface = Any;

class org::allbinary::media::audio::DowngradeSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_DowngradeSound or org::allbinary::media::audio::DowngradeSound.jclinit; }

    method jclinit() {
        return if $jci_DowngradeSound;
        $jci_DowngradeSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_DowngradeSound__soundInterface = JR.c('org::allbinary::media::audio::DowngradeSound').new.jinit_DowngradeSound_0();
    }
    method jsget_soundInterface() is rw { $jci_DowngradeSound or org::allbinary::media::audio::DowngradeSound.jclinit; $jsf_DowngradeSound__soundInterface }

    method initFields_DowngradeSound() {
        self;
    }
    method jinit_DowngradeSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/downgrade.wav');
        self.initFields_DowngradeSound();
        self;
    }
    method getInstance_0() {
        $jci_DowngradeSound or org::allbinary::media::audio::DowngradeSound.jclinit;
        return $jsf_DowngradeSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::DowngradeSound', org::allbinary::media::audio::DowngradeSound);

