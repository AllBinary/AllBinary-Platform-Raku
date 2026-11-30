# Generated Code Do Not Modify
# package org.allbinary.view.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_ViewPositionEventListenerInterface;

role org::allbinary::view::event::ViewPositionEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::view::event::ViewPositionEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ViewPositionEventListenerInterface;
        $jci_ViewPositionEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::view::event::ViewPositionEventListenerInterface', org::allbinary::view::event::ViewPositionEventListenerInterface);
JR.register('org::allbinary::view::event::ViewPositionEventListenerInterface_jstatics', org::allbinary::view::event::ViewPositionEventListenerInterface_jstatics);
#jdeclare: onChangeEvent_1

