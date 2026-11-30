# Generated Code Do Not Modify
# package org.allbinary.game.input.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::event::DownGameKeyEventListenerInterface;
need org::allbinary::game::input::event::UpGameKeyEventListenerInterface;
need org::allbinary::game::input::event::PressGameKeyEventListenerInterface;
my $jci_GameKeyEventListenerInterface;

role org::allbinary::game::input::event::GameKeyEventListenerInterface does org::allbinary::game::input::event::DownGameKeyEventListenerInterface does org::allbinary::game::input::event::UpGameKeyEventListenerInterface does org::allbinary::game::input::event::PressGameKeyEventListenerInterface {
}

class org::allbinary::game::input::event::GameKeyEventListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GameKeyEventListenerInterface;
        $jci_GameKeyEventListenerInterface = True;
    }
}


JR.register('org::allbinary::game::input::event::GameKeyEventListenerInterface', org::allbinary::game::input::event::GameKeyEventListenerInterface);
JR.register('org::allbinary::game::input::event::GameKeyEventListenerInterface_jstatics', org::allbinary::game::input::event::GameKeyEventListenerInterface_jstatics);

