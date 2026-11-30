# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_PressGameKeyEventListenerInterface;

role org::allbinary::game::input::event::PressGameKeyEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::input::event::PressGameKeyEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PressGameKeyEventListenerInterface;
        $jci_PressGameKeyEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::input::event::PressGameKeyEventListenerInterface', org::allbinary::game::input::event::PressGameKeyEventListenerInterface);
JR.register('org::allbinary::game::input::event::PressGameKeyEventListenerInterface_jstatics', org::allbinary::game::input::event::PressGameKeyEventListenerInterface_jstatics);
#jdeclare: onPressGameKeyEvent_1

