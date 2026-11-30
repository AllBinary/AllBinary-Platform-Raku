# Generated Code Do Not Modify
# package org.allbinary.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_VirtualKeyboardEventListenerInterface;

role org::allbinary::input::event::VirtualKeyboardEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::input::event::VirtualKeyboardEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_VirtualKeyboardEventListenerInterface;
        $jci_VirtualKeyboardEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::input::event::VirtualKeyboardEventListenerInterface', org::allbinary::input::event::VirtualKeyboardEventListenerInterface);
JR.register('org::allbinary::input::event::VirtualKeyboardEventListenerInterface_jstatics', org::allbinary::input::event::VirtualKeyboardEventListenerInterface_jstatics);
#jdeclare: onVirtualKeyboardEvent_1

