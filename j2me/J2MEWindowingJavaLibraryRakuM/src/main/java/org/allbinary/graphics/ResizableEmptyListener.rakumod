# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::ResizableListenerInterface;
my $jci_ResizableEmptyListener;

class org::allbinary::graphics::ResizableEmptyListener is java::lang::Object does org::allbinary::graphics::ResizableListenerInterface {

    submethod TWEAK() { $jci_ResizableEmptyListener or org::allbinary::graphics::ResizableEmptyListener.jclinit; }

    method jclinit() {
        return if $jci_ResizableEmptyListener;
        $jci_ResizableEmptyListener = True;
    }

    method initFields_ResizableEmptyListener() {
        self;
    }

    method jinit_ResizableEmptyListener_0() {
        self.jinit_Object_0();
        self.initFields_ResizableEmptyListener();
        self;
    }
    method onResizable_1($isResizable is copy) {
    }
}


JR.register('org::allbinary::graphics::ResizableEmptyListener', org::allbinary::graphics::ResizableEmptyListener);

