# Generated Code Do Not Modify
# package org.allbinary.bounds.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::AllBinaryEventObject;
my $jci_BoundsChangeEvent;

class org::allbinary::bounds::event::BoundsChangeEvent is org::allbinary::logic::util::event::AllBinaryEventObject {

    submethod TWEAK() { $jci_BoundsChangeEvent or org::allbinary::bounds::event::BoundsChangeEvent.jclinit; }

    method jclinit() {
        return if $jci_BoundsChangeEvent;
        $jci_BoundsChangeEvent = True;
        org::allbinary::logic::util::event::AllBinaryEventObject.jclinit;
    }

    method initFields_BoundsChangeEvent() {
        self;
    }
    method jinit_BoundsChangeEvent_1($rectangle is copy) {
        self.jinit_AllBinaryEventObject_1($rectangle);
        self.initFields_BoundsChangeEvent();
        self;
    }
    method getRectangle_0() {
        return self.getSource_0();
    }
}


JR.register('org::allbinary::bounds::event::BoundsChangeEvent', org::allbinary::bounds::event::BoundsChangeEvent);

