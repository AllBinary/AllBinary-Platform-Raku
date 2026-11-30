# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_GameYouLoseSound;
my $jsf_GameYouLoseSound__soundInterface = Any;

class org::allbinary::media::audio::GameYouLoseSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_GameYouLoseSound or org::allbinary::media::audio::GameYouLoseSound.jclinit; }

    method jclinit() {
        return if $jci_GameYouLoseSound;
        $jci_GameYouLoseSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_GameYouLoseSound__soundInterface = JR.c('org::allbinary::media::audio::GameYouLoseSound').new.jinit_GameYouLoseSound_0();
    }
    method jsget_soundInterface() is rw { $jci_GameYouLoseSound or org::allbinary::media::audio::GameYouLoseSound.jclinit; $jsf_GameYouLoseSound__soundInterface }

    method initFields_GameYouLoseSound() {
        self;
    }
    method jinit_GameYouLoseSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/youlose.wav');
        self.initFields_GameYouLoseSound();
        self;
    }
    method getInstance_0() {
        $jci_GameYouLoseSound or org::allbinary::media::audio::GameYouLoseSound.jclinit;
        return $jsf_GameYouLoseSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::GameYouLoseSound', org::allbinary::media::audio::GameYouLoseSound);

