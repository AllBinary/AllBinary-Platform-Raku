# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_UpKeyEventListenerInterface;

role org::allbinary::game::input::event::UpKeyEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::input::event::UpKeyEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_UpKeyEventListenerInterface;
        $jci_UpKeyEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::input::event::UpKeyEventListenerInterface', org::allbinary::game::input::event::UpKeyEventListenerInterface);
JR.register('org::allbinary::game::input::event::UpKeyEventListenerInterface_jstatics', org::allbinary::game::input::event::UpKeyEventListenerInterface_jstatics);
#jdeclare: onUpKeyEvent_1

