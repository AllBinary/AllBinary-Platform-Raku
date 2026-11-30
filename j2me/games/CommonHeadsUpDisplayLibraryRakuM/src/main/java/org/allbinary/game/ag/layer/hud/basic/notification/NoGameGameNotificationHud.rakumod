# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.notification
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud;
my $jci_NoGameGameNotificationHud;

class org::allbinary::game::ag::layer::hud::basic::notification::NoGameGameNotificationHud is org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud {

    submethod TWEAK() { $jci_NoGameGameNotificationHud or org::allbinary::game::ag::layer::hud::basic::notification::NoGameGameNotificationHud.jclinit; }

    method jclinit() {
        return if $jci_NoGameGameNotificationHud;
        $jci_NoGameGameNotificationHud = True;
        org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud.jclinit;
    }

    method initFields_NoGameGameNotificationHud() {
        self;
    }
    method jinit_NoGameGameNotificationHud_0() {
        self.jinit_GameNotificationHud_4(JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0().jf_TOPCENTER, JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0().jf_HORIZONTAL, 2, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED);
        self.initFields_NoGameGameNotificationHud();
        self.jf_updateMaxWidth = 40;
        self.jf_updateMaxHeight = 14;
        self;
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::notification::NoGameGameNotificationHud', org::allbinary::game::ag::layer::hud::basic::notification::NoGameGameNotificationHud);

