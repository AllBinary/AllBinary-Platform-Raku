# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_SelectBuildingSound;
my $jsf_SelectBuildingSound__soundInterface = Any;

class org::allbinary::media::audio::SelectBuildingSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_SelectBuildingSound or org::allbinary::media::audio::SelectBuildingSound.jclinit; }

    method jclinit() {
        return if $jci_SelectBuildingSound;
        $jci_SelectBuildingSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_SelectBuildingSound__soundInterface = JR.c('org::allbinary::media::audio::SelectBuildingSound').new.jinit_SelectBuildingSound_0();
    }
    method jsget_soundInterface() is rw { $jci_SelectBuildingSound or org::allbinary::media::audio::SelectBuildingSound.jclinit; $jsf_SelectBuildingSound__soundInterface }

    method initFields_SelectBuildingSound() {
        self;
    }
    method jinit_SelectBuildingSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/select_building.wav');
        self.initFields_SelectBuildingSound();
        self;
    }
    method getInstance_0() {
        $jci_SelectBuildingSound or org::allbinary::media::audio::SelectBuildingSound.jclinit;
        return $jsf_SelectBuildingSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::SelectBuildingSound', org::allbinary::media::audio::SelectBuildingSound);

