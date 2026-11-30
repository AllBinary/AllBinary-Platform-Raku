# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_LockedFeatureNotificationUtil;
my $jsf_LockedFeatureNotificationUtil__instance = Any;

class org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil is java::lang::Object {
    has $.jf_gameNotificationEvent is rw = Any;

    submethod TWEAK() { $jci_LockedFeatureNotificationUtil or org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil.jclinit; }

    method jclinit() {
        return if $jci_LockedFeatureNotificationUtil;
        $jci_LockedFeatureNotificationUtil = True;
        $jsf_LockedFeatureNotificationUtil__instance = JR.c('org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil').new.jinit_LockedFeatureNotificationUtil_0();
    }
    method jsget_instance() is rw { $jci_LockedFeatureNotificationUtil or org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil.jclinit; $jsf_LockedFeatureNotificationUtil__instance }

    method initFields_LockedFeatureNotificationUtil() {
        $!jf_gameNotificationEvent = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEvent').new.jinit_GameNotificationEvent_5(self, JR.c('org::allbinary::logic::system::security::licensing::LicenseStrings').getInstance_0().jf_LOCKED, JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(3), JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE);
        self;
    }

    method jinit_LockedFeatureNotificationUtil_0() {
        self.jinit_Object_0();
        self.initFields_LockedFeatureNotificationUtil();
        self;
    }
    method getInstance_0() {
        $jci_LockedFeatureNotificationUtil or org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil.jclinit;
        return $jsf_LockedFeatureNotificationUtil__instance;
    }
    method fire_0() {
        JR.c('org::allbinary::media::audio::PrimaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
        JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_gameNotificationEvent);
    }
    method fireWithColor_1($basicColor is copy) {
        JR.c('org::allbinary::media::audio::PrimaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::media::audio::ErrorSound').getInstance_0());
        $!jf_gameNotificationEvent.setBasicColorP_1($basicColor);
        JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0().fireEvent_1($!jf_gameNotificationEvent);
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil', org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil);

