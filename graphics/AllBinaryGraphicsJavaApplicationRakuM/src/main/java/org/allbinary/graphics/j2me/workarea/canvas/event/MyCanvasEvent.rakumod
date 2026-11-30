# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas.event
use v6.d;
need JR;
need java::lang::Object;
need java::util::EventObject;
my $jci_MyCanvasEvent;

class org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent is java::util::EventObject {

    submethod TWEAK() { $jci_MyCanvasEvent or org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent.jclinit; }

    method jclinit() {
        return if $jci_MyCanvasEvent;
        $jci_MyCanvasEvent = True;
        java::util::EventObject.jclinit;
    }

    method initFields_MyCanvasEvent() {
        self;
    }
    method jinit_MyCanvasEvent_1($source is copy) {
        self.jinit_EventObject_1($source);
        self.initFields_MyCanvasEvent();
        self;
    }
    method getSource_0() {
        return self.java::util::EventObject::getSource_0();
    }
    method toString_0() {
        return self.java::util::EventObject::toString_0();
    }
    method getCommand_0() {
        my $myEventSource = self.getSource_0();
        return $myEventSource.getCommand_0();
    }
    method getTreeNode_0() {
        my $myEventSource = self.getSource_0();
        return $myEventSource.getTreeNode_0();
    }
    method getAngle_0() {
        my $myEventSource = self.getSource_0();
        return $myEventSource.getAngle_0();
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent', org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent);

