# Generated Code Do Not Modify
# package org.allbinary.layer.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_ScrollMapEventListenerInterface;

role org::allbinary::layer::event::ScrollMapEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::layer::event::ScrollMapEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ScrollMapEventListenerInterface;
        $jci_ScrollMapEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::layer::event::ScrollMapEventListenerInterface', org::allbinary::layer::event::ScrollMapEventListenerInterface);
JR.register('org::allbinary::layer::event::ScrollMapEventListenerInterface_jstatics', org::allbinary::layer::event::ScrollMapEventListenerInterface_jstatics);
#jdeclare: onMoveEvent_1

