# Generated Code Do Not Modify
# package org.allbinary.animation.transition.shake
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShakeEvent;

class org::allbinary::animation::transition::shake::ShakeEvent is java::lang::Object {

    submethod TWEAK() { $jci_ShakeEvent or org::allbinary::animation::transition::shake::ShakeEvent.jclinit; }

    method jclinit() {
        return if $jci_ShakeEvent;
        $jci_ShakeEvent = True;
    }

    method initFields_ShakeEvent() {
        self;
    }
    method jinit_ShakeEvent_0() {
        self.jinit_Object_0();
        self.initFields_ShakeEvent();
        self;
    }
}


JR.register('org::allbinary::animation::transition::shake::ShakeEvent', org::allbinary::animation::transition::shake::ShakeEvent);

