# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.notification
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::graphics::hud::BasicHud;
need org::allbinary::game::layer::hud::event::GameNotificationListenerInterface;
my $jci_GameNotificationHud;
my $jsf_GameNotificationHud__NULL_GAME_NOTIFICATION = Any;

class org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud is org::allbinary::game::graphics::hud::BasicHud does org::allbinary::game::layer::hud::event::GameNotificationListenerInterface {
    has $.jf_METHOD_NAME is rw = Any;
    has $.jf_lastGameNotificationEvent is rw = Any;

    submethod TWEAK() { $jci_GameNotificationHud or org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud.jclinit; }

    method jclinit() {
        return if $jci_GameNotificationHud;
        $jci_GameNotificationHud = True;
        org::allbinary::game::graphics::hud::BasicHud.jclinit;
        $jsf_GameNotificationHud__NULL_GAME_NOTIFICATION = JR.c('org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud').new.jinit_GameNotificationHud_4(JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0().jf_TOPCENTER, JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0().jf_HORIZONTAL, 0, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED);
    }
    method jsget_NULL_GAME_NOTIFICATION() is rw { $jci_GameNotificationHud or org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud.jclinit; $jsf_GameNotificationHud__NULL_GAME_NOTIFICATION }

    method initFields_GameNotificationHud() {
        $!jf_METHOD_NAME = 'onGameNotificationEvent';
        $!jf_lastGameNotificationEvent = JR.c('org::allbinary::game::ag::layer::hud::basic::notification::GameNotification').jsget_NULL_GAME_NOTIFICATION_EVENT;
        self;
    }
    method jinit_GameNotificationHud_4($location is copy, $direction is copy, $bufferZone is copy, $basicColor is copy) {
        self.jinit_BasicHud_4($location, $direction, $bufferZone, $basicColor);
        self.initFields_GameNotificationHud();
        self;
    }
    method onEvent_1($eventObject is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(JR.c('org::allbinary::logic::util::event::EventStrings').getInstance_0().jf_PERFORMANCE_MESSAGE, self);
    }
    method onGameNotificationEvent_1($gameNotificationEvent is copy) {
        if ((!JR.same($!jf_lastGameNotificationEvent, $gameNotificationEvent))) {
            $!jf_lastGameNotificationEvent = $gameNotificationEvent;
            self.jf_logUtil.putF_3($gameNotificationEvent.getString_0(), self, $!jf_METHOD_NAME);
        }
        self.add_4($gameNotificationEvent.getString_0(), $gameNotificationEvent.getSeconds_0(), $gameNotificationEvent.getBasicColorP_0(), $gameNotificationEvent.getPermanent_0());
    }
    method add_4($string is copy, $seconds is copy, $basicColor is copy, $permanent is copy) {
    }
    method processTick_0() {
    }
    method paint_1($graphics is copy) {
    }
    method clear_0() {
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud', org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud);

