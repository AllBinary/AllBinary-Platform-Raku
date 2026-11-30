# Generated Code Do Not Modify
# package org.allbinary.game.tracking
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_TrackingEventListenerInterface;

role org::allbinary::game::tracking::TrackingEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::tracking::TrackingEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TrackingEventListenerInterface;
        $jci_TrackingEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::tracking::TrackingEventListenerInterface', org::allbinary::game::tracking::TrackingEventListenerInterface);
JR.register('org::allbinary::game::tracking::TrackingEventListenerInterface_jstatics', org::allbinary::game::tracking::TrackingEventListenerInterface_jstatics);
#jdeclare: onMovement_1

