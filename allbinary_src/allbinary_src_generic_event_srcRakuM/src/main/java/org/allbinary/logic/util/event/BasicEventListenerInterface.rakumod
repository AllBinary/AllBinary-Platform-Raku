# Generated Code Do Not Modify
# package org.allbinary.logic.util.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_BasicEventListenerInterface;

role org::allbinary::logic::util::event::BasicEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::logic::util::event::BasicEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_BasicEventListenerInterface;
        $jci_BasicEventListenerInterface = True;
    }
}


JR.register('org::allbinary::logic::util::event::BasicEventListenerInterface', org::allbinary::logic::util::event::BasicEventListenerInterface);
JR.register('org::allbinary::logic::util::event::BasicEventListenerInterface_jstatics', org::allbinary::logic::util::event::BasicEventListenerInterface_jstatics);

