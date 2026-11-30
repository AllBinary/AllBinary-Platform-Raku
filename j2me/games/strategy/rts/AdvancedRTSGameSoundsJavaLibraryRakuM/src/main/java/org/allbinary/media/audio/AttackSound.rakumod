# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::CompositeSound;
my $jci_AttackSound;
my $jsf_AttackSound__soundInterface = Any;

class org::allbinary::media::audio::AttackSound is org::allbinary::media::audio::CompositeSound {

    submethod TWEAK() { $jci_AttackSound or org::allbinary::media::audio::AttackSound.jclinit; }

    method jclinit() {
        return if $jci_AttackSound;
        $jci_AttackSound = True;
        org::allbinary::media::audio::CompositeSound.jclinit;
        $jsf_AttackSound__soundInterface = JR.c('org::allbinary::media::audio::AttackSound').new.jinit_AttackSound_0();
    }
    method jsget_soundInterface() is rw { $jci_AttackSound or org::allbinary::media::audio::AttackSound.jclinit; $jsf_AttackSound__soundInterface }

    method initFields_AttackSound() {
        self;
    }
    method jinit_AttackSound_0() {
        self.jinit_CompositeSound_1('resource:/wav/attack.wav');
        self.initFields_AttackSound();
        self;
    }
    method getInstance_0() {
        $jci_AttackSound or org::allbinary::media::audio::AttackSound.jclinit;
        return $jsf_AttackSound__soundInterface;
    }
}


JR.register('org::allbinary::media::audio::AttackSound', org::allbinary::media::audio::AttackSound);

