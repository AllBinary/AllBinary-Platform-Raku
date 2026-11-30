# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic.notification
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameNotification;
my $jsf_GameNotification__NULL_GAME_NOTIFICATION_EVENT = Any;

class org::allbinary::game::ag::layer::hud::basic::notification::GameNotification is java::lang::Object {
    has $.jf_stringList is rw = Any;
    has $.jf_timeList is rw = Any;
    has $.jf_colorList is rw = Any;

    submethod TWEAK() { $jci_GameNotification or org::allbinary::game::ag::layer::hud::basic::notification::GameNotification.jclinit; }

    method jclinit() {
        return if $jci_GameNotification;
        $jci_GameNotification = True;
        $jsf_GameNotification__NULL_GAME_NOTIFICATION_EVENT = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, 0, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
    }
    method jsget_NULL_GAME_NOTIFICATION_EVENT() is rw { $jci_GameNotification or org::allbinary::game::ag::layer::hud::basic::notification::GameNotification.jclinit; $jsf_GameNotification__NULL_GAME_NOTIFICATION_EVENT }

    method initFields_GameNotification() {
        $!jf_stringList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_timeList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_colorList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_GameNotification_0() {
        self.jinit_Object_0();
        self.initFields_GameNotification();
        self;
    }
    method add_3($string is copy, $seconds is copy, $basicColor is copy) {
        if ((!$!jf_stringList.contains_1($string))) {
            $!jf_stringList.add_1($string);
            $!jf_timeList.add_1($seconds);
            $!jf_colorList.add_1($basicColor);
        }
    }
    method clear_0() {
        $!jf_stringList.clear_0();
        $!jf_timeList.clear_0();
        $!jf_colorList.clear_0();
    }
    method getSize_0() {
        return $!jf_stringList.size_0();
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::notification::GameNotification', org::allbinary::game::ag::layer::hud::basic::notification::GameNotification);

