# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::audio::SoundsFactoryInterface;
my $jci_BaseSoundsFactory;

class org::allbinary::media::audio::BaseSoundsFactory is java::lang::Object does org::allbinary::media::audio::SoundsFactoryInterface {
    has $.jf_initialized is rw = False;

    submethod TWEAK() { $jci_BaseSoundsFactory or org::allbinary::media::audio::BaseSoundsFactory.jclinit; }

    method jclinit() {
        return if $jci_BaseSoundsFactory;
        $jci_BaseSoundsFactory = True;
    }

    method initFields_BaseSoundsFactory() {
        self;
    }

    method jinit_BaseSoundsFactory_0() {
        self.jinit_Object_0();
        self.initFields_BaseSoundsFactory();
        self;
    }
    method init_0() {
    }
    method getSoundInterfaceArray_0() {
        return JR.newArray(0, Any);
    }
    method setInitialized_1($initialized is copy) {
        $!jf_initialized = $initialized;
    }
    method isInitialized_0() {
        return $!jf_initialized;
    }
}


JR.register('org::allbinary::media::audio::BaseSoundsFactory', org::allbinary::media::audio::BaseSoundsFactory);

