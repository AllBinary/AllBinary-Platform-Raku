# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScreenListenerHandler;
my $jsf_ScreenListenerHandler__instance = Any;

class org::allbinary::graphics::ScreenListenerHandler is java::lang::Object {
    has $.jf_screenListenerInterface is rw = Any;

    submethod TWEAK() { $jci_ScreenListenerHandler or org::allbinary::graphics::ScreenListenerHandler.jclinit; }

    method jclinit() {
        return if $jci_ScreenListenerHandler;
        $jci_ScreenListenerHandler = True;
        $jsf_ScreenListenerHandler__instance = JR.c('org::allbinary::graphics::ScreenListenerHandler').new.jinit_ScreenListenerHandler_0();
    }
    method jsget_instance() is rw { $jci_ScreenListenerHandler or org::allbinary::graphics::ScreenListenerHandler.jclinit; $jsf_ScreenListenerHandler__instance }

    method initFields_ScreenListenerHandler() {
        $!jf_screenListenerInterface = JR.c('org::allbinary::graphics::ScreenEmptyListener').new.jinit_ScreenEmptyListener_0();
        self;
    }

    method jinit_ScreenListenerHandler_0() {
        self.jinit_Object_0();
        self.initFields_ScreenListenerHandler();
        self;
    }
    method getInstance_0() {
        $jci_ScreenListenerHandler or org::allbinary::graphics::ScreenListenerHandler.jclinit;
        return $jsf_ScreenListenerHandler__instance;
    }
    method setListener_1($screenListenerInterface is copy) {
        $!jf_screenListenerInterface = $screenListenerInterface;
    }
    method fireWithState_1($isFullScreen is copy) {
        $!jf_screenListenerInterface.onFullScreen_1($isFullScreen);
    }
    method fire_0() {
        $!jf_screenListenerInterface.onFullScreenDisplay_0();
    }
}


JR.register('org::allbinary::graphics::ScreenListenerHandler', org::allbinary::graphics::ScreenListenerHandler);

