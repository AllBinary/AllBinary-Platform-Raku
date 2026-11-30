# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_SelectSound;
my $jsf_SelectSound__soundInterface = Any;

class org::allbinary::media::audio::SelectSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_SelectSound or org::allbinary::media::audio::SelectSound.jclinit; }

    method jclinit() {
        return if $jci_SelectSound;
        $jci_SelectSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_SelectSound__soundInterface = JR.c('org::allbinary::media::audio::SelectSound').new.jinit_SelectSound_0();
    }
    method jsget_soundInterface() is rw { $jci_SelectSound or org::allbinary::media::audio::SelectSound.jclinit; $jsf_SelectSound__soundInterface }

    method initFields_SelectSound() {
        self;
    }
    method jinit_SelectSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/select.wav');
        self.initFields_SelectSound();
        self;
    }
    method getInstance_0() {
        $jci_SelectSound or org::allbinary::media::audio::SelectSound.jclinit;
        return $jsf_SelectSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::SelectSound', org::allbinary::media::audio::SelectSound);

