# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_ResizableListenerHandler;
my $jsf_ResizableListenerHandler__instance = Any;

class org::allbinary::graphics::ResizableListenerHandler is java::lang::Object {

    submethod TWEAK() { $jci_ResizableListenerHandler or org::allbinary::graphics::ResizableListenerHandler.jclinit; }

    method jclinit() {
        return if $jci_ResizableListenerHandler;
        $jci_ResizableListenerHandler = True;
        $jsf_ResizableListenerHandler__instance = JR.c('org::allbinary::graphics::ResizableListenerHandler').new.jinit_ResizableListenerHandler_0();
    }
    method jsget_instance() is rw { $jci_ResizableListenerHandler or org::allbinary::graphics::ResizableListenerHandler.jclinit; $jsf_ResizableListenerHandler__instance }

    method initFields_ResizableListenerHandler() {
        self;
    }

    method jinit_ResizableListenerHandler_0() {
        self.jinit_Object_0();
        self.initFields_ResizableListenerHandler();
        self;
    }
    method getInstance_0() {
        $jci_ResizableListenerHandler or org::allbinary::graphics::ResizableListenerHandler.jclinit;
        return $jsf_ResizableListenerHandler__instance;
    }
    method setListener_1($resizableListenerInterface is copy) {
    }
    method fire_1($isFullScreen is copy) {
    }
    method fireEvent_1($value is copy) {
    }
}


JR.register('org::allbinary::graphics::ResizableListenerHandler', org::allbinary::graphics::ResizableListenerHandler);

