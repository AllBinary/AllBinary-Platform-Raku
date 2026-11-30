# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_UpGameKeyEventListenerInterface;

role org::allbinary::game::input::event::UpGameKeyEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::input::event::UpGameKeyEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_UpGameKeyEventListenerInterface;
        $jci_UpGameKeyEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::input::event::UpGameKeyEventListenerInterface', org::allbinary::game::input::event::UpGameKeyEventListenerInterface);
JR.register('org::allbinary::game::input::event::UpGameKeyEventListenerInterface_jstatics', org::allbinary::game::input::event::UpGameKeyEventListenerInterface_jstatics);
#jdeclare: onUpGameKeyEvent_1

