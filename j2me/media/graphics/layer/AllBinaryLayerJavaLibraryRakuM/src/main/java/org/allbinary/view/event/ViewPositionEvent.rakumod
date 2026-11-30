# Generated Code Do Not Modify
# package org.allbinary.view.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_ViewPositionEvent;

class org::allbinary::view::event::ViewPositionEvent is org::allbinary::logic::util::event::AllBinaryEventObject {

    submethod TWEAK() { $jci_ViewPositionEvent or org::allbinary::view::event::ViewPositionEvent.jclinit; }

    method jclinit() {
        return if $jci_ViewPositionEvent;
        $jci_ViewPositionEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_ViewPositionEvent() {
        self;
    }
    method jinit_ViewPositionEvent_1($anyType is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_ViewPositionEvent();
        self;
    }
}


JR.register('org::allbinary::view::event::ViewPositionEvent', org::allbinary::view::event::ViewPositionEvent);

