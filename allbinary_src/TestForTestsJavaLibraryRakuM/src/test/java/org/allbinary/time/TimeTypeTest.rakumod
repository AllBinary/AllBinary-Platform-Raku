# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::time::TimeTypeUtil;
my $jci_TimeTypeTest;
my $jci_TimeTypeTest_TestableTimeTypeUtil;

class org::allbinary::time::TimeTypeTest is java::lang::Object {

    submethod TWEAK() { $jci_TimeTypeTest or org::allbinary::time::TimeTypeTest.jclinit; }

    method jclinit() {
        return if $jci_TimeTypeTest;
        $jci_TimeTypeTest = True;
    }

    method initFields_TimeTypeTest() {
        self;
    }

    method jinit_TimeTypeTest_0() {
        self.jinit_Object_0();
        self.initFields_TimeTypeTest();
        self;
    }
    method millisForHourLocal_1($hour is copy) {
        $jci_TimeTypeTest or org::allbinary::time::TimeTypeTest.jclinit;
        my $cal = JR.c('java::util::Calendar').getInstance_0();
        $cal.set_2(JR.c('java::util::Calendar').jsget_HOUR_OF_DAY, $hour);
        $cal.set_2(JR.c('java::util::Calendar').jsget_MINUTE, 0);
        $cal.set_2(JR.c('java::util::Calendar').jsget_SECOND, 0);
        $cal.set_2(JR.c('java::util::Calendar').jsget_MILLISECOND, 0);
        return $cal.getTimeInMillis_0();
    }
    method isNight_returnsTrue_for_hours_less_than_6_0() {
        #`( Otherwise - statement - ForEachStmt )
    }
    method isNight_returnsTrue_for_hours_greater_than_18_0() {
        #`( Otherwise - statement - ForEachStmt )
    }
    method isNight_returnsFalse_for_boundary_hours_6_and_18_0() {
        #`( Otherwise - statement - ForEachStmt )
    }
    method getNightOrDay_returns_expected_label_0() {
        my $nightUtil = JR.c('org::allbinary::time::TimeTypeTest_TestableTimeTypeUtil').new.jinit_TimeTypeTest_TestableTimeTypeUtil_1(0);
        JR.c('org::junit::jupiter::api::Assertions').assertEquals_2($nightUtil.jf_NIGHT, $nightUtil.getNightOrDay_0());
        my $dayUtil = JR.c('org::allbinary::time::TimeTypeTest_TestableTimeTypeUtil').new.jinit_TimeTypeTest_TestableTimeTypeUtil_1(12);
        JR.c('org::junit::jupiter::api::Assertions').assertEquals_2($dayUtil.jf_DAY, $dayUtil.getNightOrDay_0());
    }
    method getHourOfDay_long_converts_epoch_to_local_hour_0() {
        my $util = JR.c('org::allbinary::time::TimeTypeUtil').new.jinit_TimeTypeUtil_0();
        #`( Otherwise - statement - ForEachStmt )
    }
    method isNight_long_expected_ranges_0() {
        my $util = JR.c('org::allbinary::time::TimeTypeUtil').new.jinit_TimeTypeUtil_0();
        #`( Otherwise - statement - ForEachStmt )
        #`( Otherwise - statement - ForEachStmt )
    }
    method getNightOrDay_long_consistency_0() {
        my $util = JR.c('org::allbinary::time::TimeTypeUtil').new.jinit_TimeTypeUtil_0();
        my $nightMillis = JR.c('org::allbinary::time::TimeTypeTest').millisForHourLocal_1(0);
        my $dayMillis = JR.c('org::allbinary::time::TimeTypeTest').millisForHourLocal_1(12);
        JR.c('org::junit::jupiter::api::Assertions').assertEquals_2($util.jf_NIGHT, $util.getNightOrDay_1($nightMillis));
        JR.c('org::junit::jupiter::api::Assertions').assertEquals_2($util.jf_DAY, $util.getNightOrDay_1($dayMillis));
    }
    method boundaries_day_for_long_based_api_0() {
        my $util = JR.c('org::allbinary::time::TimeTypeUtil').new.jinit_TimeTypeUtil_0();
        #`( Otherwise - statement - ForEachStmt )
    }
    method constants_accessible_and_stable_0() {
        my $util = JR.c('org::allbinary::time::TimeTypeUtil').new.jinit_TimeTypeUtil_0();
        JR.c('org::junit::jupiter::api::Assertions').assertEquals_2('Night', $util.jf_NIGHT);
        JR.c('org::junit::jupiter::api::Assertions').assertEquals_2('Day', $util.jf_DAY);
    }
    method getInstance_returns_same_singleton_0() {
        my $a = JR.c('org::allbinary::time::TimeTypeUtil').getInstance_0();
        my $b = JR.c('org::allbinary::time::TimeTypeUtil').getInstance_0();
        JR.c('org::junit::jupiter::api::Assertions').assertSame_2($a, $b);
    }
}

class org::allbinary::time::TimeTypeTest_TestableTimeTypeUtil is org::allbinary::time::TimeTypeUtil {
    has $.jf_hour is rw = 0;

    submethod TWEAK() { $jci_TimeTypeTest_TestableTimeTypeUtil or org::allbinary::time::TimeTypeTest_TestableTimeTypeUtil.jclinit; }

    method jclinit() {
        return if $jci_TimeTypeTest_TestableTimeTypeUtil;
        $jci_TimeTypeTest_TestableTimeTypeUtil = True;
        org::allbinary::time::TimeTypeUtil.jclinit;
    }

    method initFields_TimeTypeTest_TestableTimeTypeUtil() {
        self;
    }
        method jinit_TimeTypeTest_TestableTimeTypeUtil_1($hour is copy) {
            self.jinit_TimeTypeUtil_0();
            self.initFields_TimeTypeTest_TestableTimeTypeUtil();
            $!jf_hour = $hour;
            self;
        }
        method getHourOfDay_0() {
            return $!jf_hour;
        }
}


JR.register('org::allbinary::time::TimeTypeTest', org::allbinary::time::TimeTypeTest);
JR.register('org::allbinary::time::TimeTypeTest_TestableTimeTypeUtil', org::allbinary::time::TimeTypeTest_TestableTimeTypeUtil);

