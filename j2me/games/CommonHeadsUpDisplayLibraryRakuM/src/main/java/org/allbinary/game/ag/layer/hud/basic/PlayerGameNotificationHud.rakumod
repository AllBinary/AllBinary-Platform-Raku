# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_PlayerGameNotificationHud;

class org::allbinary::game::ag::layer::hud::basic::PlayerGameNotificationHud is org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_gameTickTimeDelayHelper is rw = Any;
    has $.jf_EMPTY_STRING is rw = Any;
    has $.jf_displayInfo is rw = Any;
    has $.jf_timeDelayHelper is rw = Any;
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_gameNotification is rw = Any;
    has $.jf_permanentGameNotification is rw = Any;
    has $.jf_setAndRemoveProcessor is rw = Any;
    has $.jf_nextUnremoveableProcessor is rw = Any;
    has $.jf_processor is rw = Any;
    has $.jf_PERMANENT_GAME_NOTIFICATION is rw = Any;
    has $.jf_lastString is rw = Any;
    has $.jf_string is rw = Any;
    has $.jf_point is rw = Any;
    has $.jf_width is rw = 0;

    submethod TWEAK() { $jci_PlayerGameNotificationHud or org::allbinary::game::ag::layer::hud::basic::PlayerGameNotificationHud.jclinit; }

    method jclinit() {
        return if $jci_PlayerGameNotificationHud;
        $jci_PlayerGameNotificationHud = True;
        org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud.jclinit;
    }

    method initFields_PlayerGameNotificationHud() {
        $!jf_gameTickTimeDelayHelper = JR.c('org::allbinary::time::GameTickTimeDelayHelperFactory').getInstance_0();
        $!jf_EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_timeDelayHelper = JR.c('org::allbinary::time::TimeDelayHelper').new.jinit_TimeDelayHelper_1(0);
        $!jf_gameNotification = JR.c('org::allbinary::game::ag::layer::hud::basic::notification::GameNotification').new.jinit_GameNotification_0();
        $!jf_permanentGameNotification = JR.c('org::allbinary::game::ag::layer::hud::basic::notification::GameNotification').new.jinit_GameNotification_0();
        $!jf_setAndRemoveProcessor = JR.c('org::allbinary::game::ag::layer::hud::basic::SetAndRemoveProcessor').new.jinit_SetAndRemoveProcessor_1(self);
        $!jf_nextUnremoveableProcessor = JR.c('org::allbinary::game::ag::layer::hud::basic::NextUnremoveableProcessor').new.jinit_NextUnremoveableProcessor_1(self);
        $!jf_processor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_PERMANENT_GAME_NOTIFICATION = 'Permanent Game Notification: ';
        $!jf_lastString = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_string = $!jf_EMPTY_STRING;
        $!jf_point = JR.c('org::allbinary::graphics::CustomGPoint').jsget_NULL_CUSTOM_POINT;
        self;
    }
    method jinit_PlayerGameNotificationHud_4($location is copy, $direction is copy, $bufferZone is copy, $basicColor is copy) {
        self.jinit_GameNotificationHud_4($location, $direction, $bufferZone, $basicColor);
        self.initFields_PlayerGameNotificationHud();
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1(0);
        my $gameNotificationEventHandler = JR.c('org::allbinary::game::layer::hud::event::GameNotificationEventHandler').getInstance_0();
        $gameNotificationEventHandler.removeAllListeners_0();
        $gameNotificationEventHandler.addListenerInterface_1(self);
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        {
            self.org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud::updateMeasurement_1($graphics);
            my $font = $graphics.getFont_0();
            $!jf_width = $font.stringWidth_1($!jf_string);
            $!jf_processor.process_0();
            $!jf_processor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
            CATCH { default {
                my $jcaughtN73965 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73965, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73965;
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_UPDATE, $e);
                } else {
                    JR.throw($jcaughtN73965);
                }
            } }
        }
    }
    method getPoint_2($x is copy, $y is copy) {
        $!jf_point = JR.c('org::allbinary::graphics::CustomGPoint').getInstance3_2(0, 0);
        $!jf_point.setX_1($x);
        $!jf_point.setY_1($y);
        return $!jf_point;
    }
    method add_4($string is copy, $seconds is copy, $basicColor is copy, $permanent is copy) {
        if ($permanent.booleanValue_0()) {
            if ((!JR.same($!jf_lastString, $string))) {
                $!jf_lastString = $string;
                self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_PERMANENT_GAME_NOTIFICATION).append_1($string).toString_0(), self, self.jf_commonStrings.jf_ADD);
            }
            $!jf_permanentGameNotification.add_3($string, $seconds, $basicColor);
            $!jf_circularIndexUtil.setSize_1($!jf_permanentGameNotification.getSize_0());
        } else {
            $!jf_gameNotification.add_3($string, $seconds, $basicColor);
        }
    }
    method processTick_0() {
        if ($!jf_timeDelayHelper.isTime_1($!jf_gameTickTimeDelayHelper.jf_startTime)) {
            my $gameAdState = JR.c('org::allbinary::business::advertisement::GameAdStateFactory').getInstance_0().getCurrentInstance_0();
            if ($gameAdState.isShowingAtLocation_1(self.getLocation_0())) {
                self.jf_offsetY = JR.i32(-54);
            } else {
                self.jf_offsetY = 0;
            }
            if (($!jf_gameNotification.getSize_0() > 0)) {
                self.setAndRemove_0();
            } elsif (($!jf_permanentGameNotification.getSize_0() > 0)) {
                self.setNextUnremoveable_0();
            } else {
                $!jf_string = $!jf_EMPTY_STRING;
            }
        }
    }
    method setAndRemove_0() {
        $!jf_string = $!jf_gameNotification.jf_stringList.removeAt_1(0);
        $!jf_processor = $!jf_setAndRemoveProcessor;
    }
    method setAndRemoveProcess_0() {
        self.setX_1(JR.shr((JR.i32($!jf_displayInfo.getLastWidth_0() - $!jf_width)), 1));
        $!jf_point.setX_1(self.getX_0());
        $!jf_point.setY_1(self.getY_0());
        my $time = $!jf_gameNotification.jf_timeList.removeAt_1(0);
        my $iTime = JR.i32($time.intValue_0() * 1000);
        if (($iTime == 0)) {
            $iTime = 500;
        }
        $!jf_timeDelayHelper.jf_delay = $iTime;
        self.setBasicColorP_1($!jf_gameNotification.jf_colorList.removeAt_1(0));
    }
    method setNextUnremoveable_0() {
        my $index = $!jf_circularIndexUtil.getIndex_0();
        $!jf_string = $!jf_permanentGameNotification.jf_stringList.jf_objectArray[$index];
        $!jf_processor = $!jf_nextUnremoveableProcessor;
    }
    method setNextUnremoveableProcess_0() {
        my $index = $!jf_circularIndexUtil.getIndex_0();
        self.setX_1(JR.shr((JR.i32($!jf_displayInfo.getLastWidth_0() - $!jf_width)), 1));
        $!jf_point.setX_1(self.getX_0());
        $!jf_point.setY_1(self.getY_0());
        my $time = $!jf_permanentGameNotification.jf_timeList.jf_objectArray[$index];
        $!jf_timeDelayHelper.jf_delay = JR.i32($time.intValue_0() * 1000);
        self.setBasicColorP_1($!jf_permanentGameNotification.jf_colorList.jf_objectArray[$index]);
        $!jf_circularIndexUtil.next_0();
    }
    method clear_0() {
        $!jf_gameNotification.clear_0();
        $!jf_permanentGameNotification.clear_0();
    }
    method paint_1($graphics is copy) {
        self.jf_myFontProcessor.process_1($graphics);
        self.org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud::paintString_2($graphics, $!jf_string);
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::PlayerGameNotificationHud', org::allbinary::game::ag::layer::hud::basic::PlayerGameNotificationHud);

