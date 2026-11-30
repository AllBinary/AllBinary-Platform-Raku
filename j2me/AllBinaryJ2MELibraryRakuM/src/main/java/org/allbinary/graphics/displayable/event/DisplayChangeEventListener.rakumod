# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_DisplayChangeEventListener;

role org::allbinary::graphics::displayable::event::DisplayChangeEventListener does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::graphics::displayable::event::DisplayChangeEventListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DisplayChangeEventListener;
        $jci_DisplayChangeEventListener = True;
    }
    
}


JR.register('org::allbinary::graphics::displayable::event::DisplayChangeEventListener', org::allbinary::graphics::displayable::event::DisplayChangeEventListener);
JR.register('org::allbinary::graphics::displayable::event::DisplayChangeEventListener_jstatics', org::allbinary::graphics::displayable::event::DisplayChangeEventListener_jstatics);
#jdeclare: onDisplayChangeEvent_1

