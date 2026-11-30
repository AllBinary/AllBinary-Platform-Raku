# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::handler::BasicEventHandler;
my $jci_GameNotificationEventHandler;
my $jsf_GameNotificationEventHandler__instance = Any;

class org::allbinary::game::layer::hud::event::GameNotificationEventHandler is org::allbinary::logic::util::event::handler::BasicEventHandler {
    has $.jf_enabled is rw = False;

    submethod TWEAK() { $jci_GameNotificationEventHandler or org::allbinary::game::layer::hud::event::GameNotificationEventHandler.jclinit; }

    method jclinit() {
        return if $jci_GameNotificationEventHandler;
        $jci_GameNotificationEventHandler = True;
        org::allbinary::logic::util::event::handler::BasicEventHandler.jclinit;
        $jsf_GameNotificationEventHandler__instance = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').new.jinit_GameNotificationEventHandler_0();
    }
    method jsget_instance() is rw { $jci_GameNotificationEventHandler or org::allbinary::game::layer::hud::event::GameNotificationEventHandler.jclinit; $jsf_GameNotificationEventHandler__instance }

    method initFields_GameNotificationEventHandler() {
        $!jf_enabled = True;
        self;
    }
    method jinit_GameNotificationEventHandler_0() {
        self.jinit_BasicEventHandler_0();
        self.initFields_GameNotificationEventHandler();
        self;
    }
    method removeAllListeners_0() {
        my $eventListenerInterface = JR.c('org::allbinary::logic::util::event::NullEventListener').jsget_NULL_EVENT_LISTENER;
        my $list = self.jf_eventListenerInterfaceList;
        if (($list.size_0() > 0)) {
            $eventListenerInterface = $list.jf_objectArray[0];
        }
        self.org::allbinary::logic::util::event::handler::BasicEventHandler::removeAllListeners_0();
        if ((!JR.same($eventListenerInterface, JR.c('org::allbinary::logic::util::event::NullEventListener').jsget_NULL_EVENT_LISTENER))) {
            self.addListenerInterface_1($eventListenerInterface);
        }
    }
    method getInstance_0() {
        $jci_GameNotificationEventHandler or org::allbinary::game::layer::hud::event::GameNotificationEventHandler.jclinit;
        return $jsf_GameNotificationEventHandler__instance;
    }
    method process_2($eventObject is copy, $eventListenerInterface is copy) {
        if ((!$!jf_enabled)) {
            return;
        }
        my $gameNotificationListenerInterface = $eventListenerInterface;
        $gameNotificationListenerInterface.onGameNotificationEvent_1($eventObject);
    }
}


JR.register('org::allbinary::game::layer::hud::event::GameNotificationEventHandler', org::allbinary::game::layer::hud::event::GameNotificationEventHandler);

