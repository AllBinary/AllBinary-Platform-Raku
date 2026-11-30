# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_TextNotificationUtil;
my $jsf_TextNotificationUtil__instance = Any;

class org::allbinary::game::input::TextNotificationUtil is java::lang::Object {
    has $.jf_TWO is rw = Any;
    has $.jf_FALSE is rw = Any;
    has $.jf_gameNotificationEventHandler is rw = Any;

    submethod TWEAK() { $jci_TextNotificationUtil or org::allbinary::game::input::TextNotificationUtil.jclinit; }

    method jclinit() {
        return if $jci_TextNotificationUtil;
        $jci_TextNotificationUtil = True;
        $jsf_TextNotificationUtil__instance = JR.c('org::allbinary::game::input::TextNotificationUtil').new.jinit_TextNotificationUtil_0();
    }
    method jsget_instance() is rw { $jci_TextNotificationUtil or org::allbinary::game::input::TextNotificationUtil.jclinit; $jsf_TextNotificationUtil__instance }

    method initFields_TextNotificationUtil() {
        $!jf_TWO = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(2);
        $!jf_FALSE = JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE;
        $!jf_gameNotificationEventHandler = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0();
        self;
    }

    method jinit_TextNotificationUtil_0() {
        self.jinit_Object_0();
        self.initFields_TextNotificationUtil();
        self;
    }
    method getInstance_0() {
        $jci_TextNotificationUtil or org::allbinary::game::input::TextNotificationUtil.jclinit;
        return $jsf_TextNotificationUtil__instance;
    }
    method fireError_1($message is copy) {
        JR.c('org::allbinary::media::audio::PrimaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
        self.fire_1($message);
    }
    method fireNew_1($message is copy) {
        JR.c('org::allbinary::media::audio::PrimaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::media::audio::SelectSound').getInstance_0());
        self.fire_1($message);
    }
    method fireSuccess_1($message is copy) {
        JR.c('org::allbinary::media::audio::PrimaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::media::audio::SelectSound').getInstance_0());
        self.fire_1($message);
    }
    method fire_1($message is copy) {
        my $gameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, $message, $!jf_TWO, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED, $!jf_FALSE);
        $!jf_gameNotificationEventHandler.fireEvent_1($gameNotificationEvent);
    }
}


JR.register('org::allbinary::game::input::TextNotificationUtil', org::allbinary::game::input::TextNotificationUtil);

