# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_GameBeginSound;
my $jsf_GameBeginSound__soundInterface = Any;

class org::allbinary::media::audio::GameBeginSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_GameBeginSound or org::allbinary::media::audio::GameBeginSound.jclinit; }

    method jclinit() {
        return if $jci_GameBeginSound;
        $jci_GameBeginSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_GameBeginSound__soundInterface = JR.c('org::allbinary::media::audio::GameBeginSound').new.jinit_GameBeginSound_0();
    }
    method jsget_soundInterface() is rw { $jci_GameBeginSound or org::allbinary::media::audio::GameBeginSound.jclinit; $jsf_GameBeginSound__soundInterface }

    method initFields_GameBeginSound() {
        self;
    }
    method jinit_GameBeginSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/begin.wav');
        self.initFields_GameBeginSound();
        self;
    }
    method getInstance_0() {
        $jci_GameBeginSound or org::allbinary::media::audio::GameBeginSound.jclinit;
        return $jsf_GameBeginSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::GameBeginSound', org::allbinary::media::audio::GameBeginSound);

