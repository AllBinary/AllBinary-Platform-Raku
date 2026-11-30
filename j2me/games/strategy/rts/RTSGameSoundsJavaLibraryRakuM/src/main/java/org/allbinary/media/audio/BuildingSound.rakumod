# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_BuildingSound;
my $jsf_BuildingSound__soundInterface = Any;

class org::allbinary::media::audio::BuildingSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_BuildingSound or org::allbinary::media::audio::BuildingSound.jclinit; }

    method jclinit() {
        return if $jci_BuildingSound;
        $jci_BuildingSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_BuildingSound__soundInterface = JR.c('org::allbinary::media::audio::BuildingSound').new.jinit_BuildingSound_0();
    }
    method jsget_soundInterface() is rw { $jci_BuildingSound or org::allbinary::media::audio::BuildingSound.jclinit; $jsf_BuildingSound__soundInterface }

    method initFields_BuildingSound() {
        self;
    }
    method jinit_BuildingSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/building.wav');
        self.initFields_BuildingSound();
        self;
    }
    method getInstance_0() {
        $jci_BuildingSound or org::allbinary::media::audio::BuildingSound.jclinit;
        return $jsf_BuildingSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::BuildingSound', org::allbinary::media::audio::BuildingSound);

