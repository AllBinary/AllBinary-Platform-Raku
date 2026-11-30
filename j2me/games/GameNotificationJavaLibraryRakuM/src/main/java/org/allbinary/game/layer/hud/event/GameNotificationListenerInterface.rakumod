# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.event
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::event::EventListenerInterface;
my $jci_GameNotificationListenerInterface;

role org::allbinary::game::layer::hud::event::GameNotificationListenerInterface does org::allbinary::logic::util::event::EventListenerInterface {
}

class org::allbinary::game::layer::hud::event::GameNotificationListenerInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GameNotificationListenerInterface;
        $jci_GameNotificationListenerInterface = True;
    }
    
}


JR.register('org::allbinary::game::layer::hud::event::GameNotificationListenerInterface', org::allbinary::game::layer::hud::event::GameNotificationListenerInterface);
JR.register('org::allbinary::game::layer::hud::event::GameNotificationListenerInterface_jstatics', org::allbinary::game::layer::hud::event::GameNotificationListenerInterface_jstatics);
#jdeclare: onGameNotificationEvent_1

