# Generated Code Do Not Modify
# package org.allbinary.logic.util.event
use v6.d;
need JR;
need java::lang::Object;
my $jci_EventListenerInterface;

role org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::logic::util::event::EventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_EventListenerInterface;
        $jci_EventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::logic::util::event::EventListenerInterface', org::allbinary::logic::util::event::EventListenerInterface);
JR.register('org::allbinary::logic::util::event::EventListenerInterface_jstatics', org::allbinary::logic::util::event::EventListenerInterface_jstatics);
#jdeclare: onEvent_1

