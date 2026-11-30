# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_DemoGameMidletEventHandler;
my $jsf_DemoGameMidletEventHandler__gameKeyEventHandler = Any;

class org::allbinary::game::midlet::DemoGameMidletEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_DemoGameMidletEventHandler or org::allbinary::game::midlet::DemoGameMidletEventHandler.jclinit; }

    method jclinit() {
        return if $jci_DemoGameMidletEventHandler;
        $jci_DemoGameMidletEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_DemoGameMidletEventHandler__gameKeyEventHandler = JR.c('org::allbinary::game::midlet::DemoGameMidletEventHandler').new.jinit_DemoGameMidletEventHandler_0();
    }
    method jsget_gameKeyEventHandler() is rw { $jci_DemoGameMidletEventHandler or org::allbinary::game::midlet::DemoGameMidletEventHandler.jclinit; $jsf_DemoGameMidletEventHandler__gameKeyEventHandler }

    method initFields_DemoGameMidletEventHandler() {
        self;
    }
    method jinit_DemoGameMidletEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_DemoGameMidletEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_DemoGameMidletEventHandler or org::allbinary::game::midlet::DemoGameMidletEventHandler.jclinit;
        return $jsf_DemoGameMidletEventHandler__gameKeyEventHandler;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $demoGameMidletEventListener = $eventListenerInterface;
        $demoGameMidletEventListener.onDemoGameMidletEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::midlet::DemoGameMidletEventHandler', org::allbinary::game::midlet::DemoGameMidletEventHandler);

