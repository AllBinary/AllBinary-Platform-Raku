# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::ScreenListenerInterface;
my $jci_ScreenEmptyListener;

class org::allbinary::graphics::ScreenEmptyListener is java::lang::Object does org::allbinary::graphics::ScreenListenerInterface {

    submethod TWEAK() { $jci_ScreenEmptyListener or org::allbinary::graphics::ScreenEmptyListener.jclinit; }

    method jclinit() {
        return if $jci_ScreenEmptyListener;
        $jci_ScreenEmptyListener = True;
    }

    method initFields_ScreenEmptyListener() {
        self;
    }

    method jinit_ScreenEmptyListener_0() {
        self.jinit_Object_0();
        self.initFields_ScreenEmptyListener();
        self;
    }
    method onFullScreen_1($isFullScreen is copy) {
    }
    method onFullScreenDisplay_0() {
    }
}


JR.register('org::allbinary::graphics::ScreenEmptyListener', org::allbinary::graphics::ScreenEmptyListener);

