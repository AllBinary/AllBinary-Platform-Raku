# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_TimeUtil;
my $jsf_TimeUtil__instance = Any;
my $jsf_TimeUtil__calendar = Any;

class org::allbinary::time::TimeUtil is java::lang::Object {

    submethod TWEAK() { $jci_TimeUtil or org::allbinary::time::TimeUtil.jclinit; }

    method jclinit() {
        return if $jci_TimeUtil;
        $jci_TimeUtil = True;
        $jsf_TimeUtil__instance = JR.c('org::allbinary::time::TimeUtil').new.jinit_TimeUtil_0();
        $jsf_TimeUtil__calendar = JR.c('java::util::Calendar').getInstance_0();
    }
    method jsget_instance() is rw { $jci_TimeUtil or org::allbinary::time::TimeUtil.jclinit; $jsf_TimeUtil__instance }
    method jsget_calendar() is rw { $jci_TimeUtil or org::allbinary::time::TimeUtil.jclinit; $jsf_TimeUtil__calendar }

    method initFields_TimeUtil() {
        self;
    }

    method jinit_TimeUtil_0() {
        self.jinit_Object_0();
        self.initFields_TimeUtil();
        self;
    }
    method getInstance_0() {
        $jci_TimeUtil or org::allbinary::time::TimeUtil.jclinit;
        return $jsf_TimeUtil__instance;
    }
    method setCalendar_5($calendar is copy, $yearString is copy, $monthString is copy, $dayString is copy, $hourString is copy) {
        my $year = $yearString.intValue_0();
        my $month = $monthString.intValue_0();
        my $day = $dayString.intValue_0();
        my $hour = $hourString.intValue_0();
        $calendar.set_5($year, $month, $day, $hour, 0);
    }
    method setCalendarWithTime_7($calendar is copy, $yearString is copy, $monthString is copy, $dayString is copy, $hourString is copy, $minuteString is copy, $secondString is copy) {
        my $year = $yearString.intValue_0();
        my $month = $monthString.intValue_0();
        my $day = $dayString.intValue_0();
        my $hour = $hourString.intValue_0();
        my $minute = $minuteString.intValue_0();
        my $second = $secondString.intValue_0();
        $calendar.set_6($year, $month, $day, $hour, $minute, $second);
    }
    method setExpirationCalendar_7($calendar is copy, $yearsString is copy, $monthsString is copy, $daysString is copy, $hoursString is copy, $minutesString is copy, $secondsString is copy) {
        my $year = JR.i32($calendar.get_1(JR.c('java::util::Calendar').jsget_YEAR) + $yearsString.intValue_0());
        my $month = JR.i32($calendar.get_1(JR.c('java::util::Calendar').jsget_MONTH) + $monthsString.intValue_0());
        my $day = JR.i32($calendar.get_1(JR.c('java::util::Calendar').jsget_DAY_OF_MONTH) + $daysString.intValue_0());
        my $hour = JR.i32($calendar.get_1(JR.c('java::util::Calendar').jsget_HOUR) + $hoursString.intValue_0());
        my $minute = JR.i32($calendar.get_1(JR.c('java::util::Calendar').jsget_MINUTE) + $minutesString.intValue_0());
        my $second = JR.i32($calendar.get_1(JR.c('java::util::Calendar').jsget_SECOND) + $secondsString.intValue_0());
        $calendar.set_6($year, $month, $day, $hour, $minute, $second);
    }
    method getTotalTime_6($yearString is copy, $monthString is copy, $dayString is copy, $hourString is copy, $minuteString is copy, $secondString is copy) {
        my $time = $jsf_TimeUtil__calendar.getTimeInMillis_0();
        self.setExpirationCalendar_7($jsf_TimeUtil__calendar, $yearString, $monthString, $dayString, $hourString, $minuteString, $secondString);
        my $timeDelta = $jsf_TimeUtil__calendar.getTimeInMillis_0();
        return JR.i64($timeDelta - $time);
    }
}


JR.register('org::allbinary::time::TimeUtil', org::allbinary::time::TimeUtil);

