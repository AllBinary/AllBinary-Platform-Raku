# Generated Code Do Not Modify
# package org.allbinary.bounds.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_BoundsChangeEventListener;

role org::allbinary::bounds::event::BoundsChangeEventListener does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::bounds::event::BoundsChangeEventListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BoundsChangeEventListener;
        $jci_BoundsChangeEventListener = True;
    }
    
}


JR.register('org::allbinary::bounds::event::BoundsChangeEventListener', org::allbinary::bounds::event::BoundsChangeEventListener);
JR.register('org::allbinary::bounds::event::BoundsChangeEventListener_jstatics', org::allbinary::bounds::event::BoundsChangeEventListener_jstatics);
#jdeclare: onBoundsChangeEvent_1

