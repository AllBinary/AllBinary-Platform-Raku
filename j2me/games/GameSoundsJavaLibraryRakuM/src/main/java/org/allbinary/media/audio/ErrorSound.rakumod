# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_ErrorSound;
my $jsf_ErrorSound__soundInterface = Any;

class org::allbinary::media::audio::ErrorSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_ErrorSound or org::allbinary::media::audio::ErrorSound.jclinit; }

    method jclinit() {
        return if $jci_ErrorSound;
        $jci_ErrorSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_ErrorSound__soundInterface = JR.c('org::allbinary::media::audio::ErrorSound').new.jinit_ErrorSound_0();
    }
    method jsget_soundInterface() is rw { $jci_ErrorSound or org::allbinary::media::audio::ErrorSound.jclinit; $jsf_ErrorSound__soundInterface }

    method initFields_ErrorSound() {
        self;
    }
    method jinit_ErrorSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/error.wav');
        self.initFields_ErrorSound();
        self;
    }
    method getInstance_0() {
        $jci_ErrorSound or org::allbinary::media::audio::ErrorSound.jclinit;
        return $jsf_ErrorSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::ErrorSound', org::allbinary::media::audio::ErrorSound);

