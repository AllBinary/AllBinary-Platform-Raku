# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_GameMidletEventHandler;
my $jsf_GameMidletEventHandler__gameKeyEventHandler = Any;

class org::allbinary::game::midlet::GameMidletEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {

    submethod TWEAK() { $jci_GameMidletEventHandler or org::allbinary::game::midlet::GameMidletEventHandler.jclinit; }

    method jclinit() {
        return if $jci_GameMidletEventHandler;
        $jci_GameMidletEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_GameMidletEventHandler__gameKeyEventHandler = JR.c('org::allbinary::game::midlet::GameMidletEventHandler').new.jinit_GameMidletEventHandler_0();
    }
    method jsget_gameKeyEventHandler() is rw { $jci_GameMidletEventHandler or org::allbinary::game::midlet::GameMidletEventHandler.jclinit; $jsf_GameMidletEventHandler__gameKeyEventHandler }

    method initFields_GameMidletEventHandler() {
        self;
    }
    method jinit_GameMidletEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_GameMidletEventHandler();
        self;
    }
    method getInstance_0() {
        $jci_GameMidletEventHandler or org::allbinary::game::midlet::GameMidletEventHandler.jclinit;
        return $jsf_GameMidletEventHandler__gameKeyEventHandler;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        my $gameMidletEventListener = $eventListenerInterface;
        $gameMidletEventListener.onGameEnd_1($eventObject);
    }
}


JR.register('org::allbinary::game::midlet::GameMidletEventHandler', org::allbinary::game::midlet::GameMidletEventHandler);

