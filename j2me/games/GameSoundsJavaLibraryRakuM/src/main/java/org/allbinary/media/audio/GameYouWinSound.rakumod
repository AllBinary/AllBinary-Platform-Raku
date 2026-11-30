# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_GameYouWinSound;
my $jsf_GameYouWinSound__soundInterface = Any;

class org::allbinary::media::audio::GameYouWinSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_GameYouWinSound or org::allbinary::media::audio::GameYouWinSound.jclinit; }

    method jclinit() {
        return if $jci_GameYouWinSound;
        $jci_GameYouWinSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_GameYouWinSound__soundInterface = JR.c('org::allbinary::media::audio::GameYouWinSound').new.jinit_GameYouWinSound_0();
    }
    method jsget_soundInterface() is rw { $jci_GameYouWinSound or org::allbinary::media::audio::GameYouWinSound.jclinit; $jsf_GameYouWinSound__soundInterface }

    method initFields_GameYouWinSound() {
        self;
    }
    method jinit_GameYouWinSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/youwin.wav');
        self.initFields_GameYouWinSound();
        self;
    }
    method getInstance_0() {
        $jci_GameYouWinSound or org::allbinary::media::audio::GameYouWinSound.jclinit;
        return $jsf_GameYouWinSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::GameYouWinSound', org::allbinary::media::audio::GameYouWinSound);

