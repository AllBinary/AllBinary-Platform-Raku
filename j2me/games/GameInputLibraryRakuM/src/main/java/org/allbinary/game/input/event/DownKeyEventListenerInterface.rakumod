# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_DownKeyEventListenerInterface;

role org::allbinary::game::input::event::DownKeyEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::input::event::DownKeyEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DownKeyEventListenerInterface;
        $jci_DownKeyEventListenerInterface = True;
    }
    
    
}


JR.register('org::allbinary::game::input::event::DownKeyEventListenerInterface', org::allbinary::game::input::event::DownKeyEventListenerInterface);
JR.register('org::allbinary::game::input::event::DownKeyEventListenerInterface_jstatics', org::allbinary::game::input::event::DownKeyEventListenerInterface_jstatics);
#jdeclare: onDownKeyEvent_1 onDownKey_1

