# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_DisplayChangeEvent;

class org::allbinary::graphics::displayable::event::DisplayChangeEvent is org::allbinary::logic::util::event::AllBinaryEventObject {

    submethod TWEAK() { $jci_DisplayChangeEvent or org::allbinary::graphics::displayable::event::DisplayChangeEvent.jclinit; }

    method jclinit() {
        return if $jci_DisplayChangeEvent;
        $jci_DisplayChangeEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_DisplayChangeEvent() {
        self;
    }
    method jinit_DisplayChangeEvent_1($anyType is copy) {
        self.jinit_AllBinaryEventObject_1($anyType);
        self.initFields_DisplayChangeEvent();
        self;
    }
}


JR.register('org::allbinary::graphics::displayable::event::DisplayChangeEvent', org::allbinary::graphics::displayable::event::DisplayChangeEvent);

