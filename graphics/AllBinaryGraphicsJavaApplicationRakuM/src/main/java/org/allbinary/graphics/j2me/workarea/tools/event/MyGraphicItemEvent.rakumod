# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools.event
use v6.d;
need JR;
need java::lang::Object;
need java::util::EventObject;
my $jci_MyGraphicItemEvent;

class org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent is java::util::EventObject {

    submethod TWEAK() { $jci_MyGraphicItemEvent or org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent.jclinit; }

    method jclinit() {
        return if $jci_MyGraphicItemEvent;
        $jci_MyGraphicItemEvent = True;
        java::util::EventObject.jclinit;
    }

    method initFields_MyGraphicItemEvent() {
        self;
    }
    method jinit_MyGraphicItemEvent_1($source is copy) {
        self.jinit_EventObject_1($source);
        self.initFields_MyGraphicItemEvent();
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


JR.register('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent', org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent);

