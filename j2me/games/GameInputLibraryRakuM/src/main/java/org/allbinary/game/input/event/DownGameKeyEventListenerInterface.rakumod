# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_DownGameKeyEventListenerInterface;

role org::allbinary::game::input::event::DownGameKeyEventListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::input::event::DownGameKeyEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DownGameKeyEventListenerInterface;
        $jci_DownGameKeyEventListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::input::event::DownGameKeyEventListenerInterface', org::allbinary::game::input::event::DownGameKeyEventListenerInterface);
JR.register('org::allbinary::game::input::event::DownGameKeyEventListenerInterface_jstatics', org::allbinary::game::input::event::DownGameKeyEventListenerInterface_jstatics);
#jdeclare: onDownGameKeyEvent_1

