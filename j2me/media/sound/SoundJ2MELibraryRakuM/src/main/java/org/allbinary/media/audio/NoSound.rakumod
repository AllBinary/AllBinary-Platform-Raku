# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::Sound;
my $jci_NoSound;
my $jsf_NoSound__instance = Any;

class org::allbinary::media::audio::NoSound is org::allbinary::media::audio::Sound {

    submethod TWEAK() { $jci_NoSound or org::allbinary::media::audio::NoSound.jclinit; }

    method jclinit() {
        return if $jci_NoSound;
        $jci_NoSound = True;
        org::allbinary::media::audio::Sound.jclinit;
        $jsf_NoSound__instance = JR.c('org::allbinary::media::audio::NoSound').new.jinit_NoSound_0();
    }
    method jsget_instance() is rw { $jci_NoSound or org::allbinary::media::audio::NoSound.jclinit; $jsf_NoSound__instance }

    method initFields_NoSound() {
        self;
    }
    method getInstance_0() {
        $jci_NoSound or org::allbinary::media::audio::NoSound.jclinit;
        return $jsf_NoSound__instance;
    }
    method jinit_NoSound_0() {
        self.jinit_Sound_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.initFields_NoSound();
        self.setPlayerP_1(JR.c('org::allbinary::media::audio::NoPlayer').jsget_NO_PLAYER);
        self;
    }
}


JR.register('org::allbinary::media::audio::NoSound', org::allbinary::media::audio::NoSound);

