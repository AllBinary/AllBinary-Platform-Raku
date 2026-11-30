# Generated Code Do Not Modify
# package org.allbinary.media.audio
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::media::Control;
my $jci_NullControl;

class org::allbinary::media::audio::NullControl is java::lang::Object does javax::microedition::media::Control {

    submethod TWEAK() { $jci_NullControl or org::allbinary::media::audio::NullControl.jclinit; }

    method jclinit() {
        return if $jci_NullControl;
        $jci_NullControl = True;
    }

    method initFields_NullControl() {
        self;
    }

    method jinit_NullControl_0() {
        self.jinit_Object_0();
        self.initFields_NullControl();
        self;
    }
}


JR.register('org::allbinary::media::audio::NullControl', org::allbinary::media::audio::NullControl);

