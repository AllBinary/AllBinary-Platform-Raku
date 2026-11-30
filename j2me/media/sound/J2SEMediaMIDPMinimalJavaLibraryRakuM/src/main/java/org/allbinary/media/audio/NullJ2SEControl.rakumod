# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need javax::sound::sampled::Control;
my $jci_NullJ2SEControl;

class org::allbinary::media::audio::NullJ2SEControl is java::lang::Object does javax::sound::sampled::Control {

    submethod TWEAK() { $jci_NullJ2SEControl or org::allbinary::media::audio::NullJ2SEControl.jclinit; }

    method jclinit() {
        return if $jci_NullJ2SEControl;
        $jci_NullJ2SEControl = True;
    }

    method initFields_NullJ2SEControl() {
        self;
    }
    method jinit_NullJ2SEControl_1($type is copy) {
        self.jinit_Object_1($type);
        self.initFields_NullJ2SEControl();
        self;
    }
}


JR.register('org::allbinary::media::audio::NullJ2SEControl', org::allbinary::media::audio::NullJ2SEControl);

