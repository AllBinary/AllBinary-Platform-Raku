# Generated Code Do Not Modify
# package org.allbinary.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_VirtualKeyboardEvent;

class org::allbinary::input::event::VirtualKeyboardEvent is org::allbinary::logic::util::event::AllBinaryEventObject {

    submethod TWEAK() { $jci_VirtualKeyboardEvent or org::allbinary::input::event::VirtualKeyboardEvent.jclinit; }

    method jclinit() {
        return if $jci_VirtualKeyboardEvent;
        $jci_VirtualKeyboardEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_VirtualKeyboardEvent() {
        self;
    }
    method jinit_VirtualKeyboardEvent_1($anyType is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_VirtualKeyboardEvent();
        self;
    }
}


JR.register('org::allbinary::input::event::VirtualKeyboardEvent', org::allbinary::input::event::VirtualKeyboardEvent);

