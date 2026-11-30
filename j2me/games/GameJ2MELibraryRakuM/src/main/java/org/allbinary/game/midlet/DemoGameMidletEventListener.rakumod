# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_DemoGameMidletEventListener;

role org::allbinary::game::midlet::DemoGameMidletEventListener does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::midlet::DemoGameMidletEventListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_DemoGameMidletEventListener;
        $jci_DemoGameMidletEventListener = True;
    }
    
    
    
}


JR.register('org::allbinary::game::midlet::DemoGameMidletEventListener', org::allbinary::game::midlet::DemoGameMidletEventListener);
JR.register('org::allbinary::game::midlet::DemoGameMidletEventListener_jstatics', org::allbinary::game::midlet::DemoGameMidletEventListener_jstatics);
#jdeclare: onDemoStart_0 onGameStart_0 onDemoGameMidletEvent_1

