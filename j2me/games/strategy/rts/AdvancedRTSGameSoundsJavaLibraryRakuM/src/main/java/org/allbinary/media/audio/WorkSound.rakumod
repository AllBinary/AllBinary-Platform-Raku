# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_WorkSound;
my $jsf_WorkSound__soundInterface = Any;

class org::allbinary::media::audio::WorkSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_WorkSound or org::allbinary::media::audio::WorkSound.jclinit; }

    method jclinit() {
        return if $jci_WorkSound;
        $jci_WorkSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_WorkSound__soundInterface = JR.c('org::allbinary::media::audio::WorkSound').new.jinit_WorkSound_0();
    }
    method jsget_soundInterface() is rw { $jci_WorkSound or org::allbinary::media::audio::WorkSound.jclinit; $jsf_WorkSound__soundInterface }

    method initFields_WorkSound() {
        self;
    }
    method jinit_WorkSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/work.wav');
        self.initFields_WorkSound();
        self;
    }
    method getInstance_0() {
        $jci_WorkSound or org::allbinary::media::audio::WorkSound.jclinit;
        return $jsf_WorkSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::WorkSound', org::allbinary::media::audio::WorkSound);

