# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.notification
use v6.d;
need JR;
need java::lang::Object;
my $jci_NoGameNotificationHudSingleton;
my $jsf_NoGameNotificationHudSingleton__instance = Any;

class org::allbinary::game::ag::layer::hud::basic::notification::NoGameNotificationHudSingleton is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_gameNotificationHud is rw = Any;

    submethod TWEAK() { $jci_NoGameNotificationHudSingleton or org::allbinary::game::ag::layer::hud::basic::notification::NoGameNotificationHudSingleton.jclinit; }

    method jclinit() {
        return if $jci_NoGameNotificationHudSingleton;
        $jci_NoGameNotificationHudSingleton = True;
        $jsf_NoGameNotificationHudSingleton__instance = JR.c('org::allbinary::game::ag::layer::hud::basic::notification::NoGameNotificationHudSingleton').new.jinit_NoGameNotificationHudSingleton_0();
    }
    method jsget_instance() is rw { $jci_NoGameNotificationHudSingleton or org::allbinary::game::ag::layer::hud::basic::notification::NoGameNotificationHudSingleton.jclinit; $jsf_NoGameNotificationHudSingleton__instance }

    method initFields_NoGameNotificationHudSingleton() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_gameNotificationHud = JR.c('org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud').jsget_NULL_GAME_NOTIFICATION;
        self;
    }
    method getInstance_0() {
        $jci_NoGameNotificationHudSingleton or org::allbinary::game::ag::layer::hud::basic::notification::NoGameNotificationHudSingleton.jclinit;
        return $jsf_NoGameNotificationHudSingleton__instance;
    }
    method jinit_NoGameNotificationHudSingleton_0() {
        self.jinit_Object_0();
        self.initFields_NoGameNotificationHudSingleton();
        {
            my $basicHudFactory = JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0();
            $!jf_gameNotificationHud = JR.c('org::allbinary::game::ag::layer::hud::basic::notification::NoGameGameNotificationHud').new.jinit_NoGameGameNotificationHud_0();
            CATCH { default {
                my $jcaughtN69099 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69099, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69099;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN69099);
                }
            } }
        }
        self;
    }
    method getGameNotificationHud_0() {
        return $!jf_gameNotificationHud;
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::notification::NoGameNotificationHudSingleton', org::allbinary::game::ag::layer::hud::basic::notification::NoGameNotificationHudSingleton);

