# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_GameMidletEventListener;

role org::allbinary::game::midlet::GameMidletEventListener does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::midlet::GameMidletEventListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GameMidletEventListener;
        $jci_GameMidletEventListener = True;
    }
    
}


JR.register('org::allbinary::game::midlet::GameMidletEventListener', org::allbinary::game::midlet::GameMidletEventListener);
JR.register('org::allbinary::game::midlet::GameMidletEventListener_jstatics', org::allbinary::game::midlet::GameMidletEventListener_jstatics);
#jdeclare: onGameEnd_1

