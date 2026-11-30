# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScreenCapture;

class org::allbinary::graphics::ScreenCapture is java::lang::Object {

    submethod TWEAK() { $jci_ScreenCapture or org::allbinary::graphics::ScreenCapture.jclinit; }

    method jclinit() {
        return if $jci_ScreenCapture;
        $jci_ScreenCapture = True;
    }

    method initFields_ScreenCapture() {
        self;
    }

    method jinit_ScreenCapture_0() {
        self.jinit_Object_0();
        self.initFields_ScreenCapture();
        self;
    }
    method saveFrame_0() {
    }
    method startRecording_0() {
    }
    method endRecording_0() {
    }
}


JR.register('org::allbinary::graphics::ScreenCapture', org::allbinary::graphics::ScreenCapture);

