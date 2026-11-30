# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_TimeTypeUtil;
my $jsf_TimeTypeUtil__instance = Any;

class org::allbinary::time::TimeTypeUtil is java::lang::Object {
    has $.jf_NIGHT is rw = Any;
    has $.jf_DAY is rw = Any;

    submethod TWEAK() { $jci_TimeTypeUtil or org::allbinary::time::TimeTypeUtil.jclinit; }

    method jclinit() {
        return if $jci_TimeTypeUtil;
        $jci_TimeTypeUtil = True;
        $jsf_TimeTypeUtil__instance = JR.c('org::allbinary::time::TimeTypeUtil').new.jinit_TimeTypeUtil_0();
    }
    method jsget_instance() is rw { $jci_TimeTypeUtil or org::allbinary::time::TimeTypeUtil.jclinit; $jsf_TimeTypeUtil__instance }

    method initFields_TimeTypeUtil() {
        $!jf_NIGHT = 'Night';
        $!jf_DAY = 'Day';
        self;
    }

    method jinit_TimeTypeUtil_0() {
        self.jinit_Object_0();
        self.initFields_TimeTypeUtil();
        self;
    }
    method getInstance_0() {
        $jci_TimeTypeUtil or org::allbinary::time::TimeTypeUtil.jclinit;
        return $jsf_TimeTypeUtil__instance;
    }
    method isNight_0() {
        my $hoursOfDay = self.getHourOfDay_0();
        return (($hoursOfDay < 6) || ($hoursOfDay > 18));
    }
    method getHourOfDay_0() {
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        return $calendar.get_1(JR.c('java::util::Calendar').jsget_HOUR_OF_DAY);
    }
    method getNightOrDay_0() {
        return (self.isNight_0() ?? $!jf_NIGHT !! $!jf_DAY);
    }
    method getHourOfDay_1($timeInMillis is copy) {
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        $calendar.setTimeInMillis_1($timeInMillis);
        return $calendar.get_1(JR.c('java::util::Calendar').jsget_HOUR_OF_DAY);
    }
    method isNight_1($timeInMillis is copy) {
        my $hoursOfDay = self.getHourOfDay_1($timeInMillis);
        return (($hoursOfDay < 6) || ($hoursOfDay > 18));
    }
    method getNightOrDay_1($timeInMillis is copy) {
        return (self.isNight_1($timeInMillis) ?? $!jf_NIGHT !! $!jf_DAY);
    }
}


JR.register('org::allbinary::time::TimeTypeUtil', org::allbinary::time::TimeTypeUtil);

