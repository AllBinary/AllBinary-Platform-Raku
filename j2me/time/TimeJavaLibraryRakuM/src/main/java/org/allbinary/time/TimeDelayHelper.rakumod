# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_TimeDelayHelper;

class org::allbinary::time::TimeDelayHelper is java::lang::Object {
    has $.jf_startTime is rw = 0;
    has $.jf_elapsedTimeAtPause is rw = 0;
    has $.jf_delay is rw = 0;

    submethod TWEAK() { $jci_TimeDelayHelper or org::allbinary::time::TimeDelayHelper.jclinit; }

    method jclinit() {
        return if $jci_TimeDelayHelper;
        $jci_TimeDelayHelper = True;
    }

    method initFields_TimeDelayHelper() {
        $!jf_startTime = JR.i32(-1);
        $!jf_elapsedTimeAtPause = JR.c('java::lang::Long').jsget_MIN_VALUE;
        self;
    }
    method jinit_TimeDelayHelper_1($delay is copy) {
        self.jinit_Object_0();
        self.initFields_TimeDelayHelper();
        $!jf_delay = $delay;
        self.setStartTimeTNT_0();
        self;
    }
    method isTimeTNT_0() {
        my $currentTime = JR.c('java::lang::System').currentTimeMillis_0();
        if ((JR.i64($currentTime - $!jf_startTime) > $!jf_delay)) {
            $!jf_startTime = $currentTime;
            return True;
        }
        return False;
    }
    method isTimeSinceTNT_1($delay is copy) {
        my $currentTime = JR.c('java::lang::System').currentTimeMillis_0();
        if ((JR.i64($currentTime - $!jf_startTime) > $delay)) {
            $!jf_startTime = $currentTime;
            return True;
        }
        return False;
    }
    method isTime_1($currentTime is copy) {
        if ((JR.i64($currentTime - $!jf_startTime) > $!jf_delay)) {
            $!jf_startTime = $currentTime;
            return True;
        }
        return False;
    }
    method isTimeWithoutReset_1($currentTime is copy) {
        if ((JR.i64($currentTime - $!jf_startTime) > $!jf_delay)) {
            return True;
        }
        return False;
    }
    method isTimeSince_2($delay is copy, $currentTime is copy) {
        if ((JR.i64($currentTime - $!jf_startTime) > $!jf_delay)) {
            $!jf_startTime = $currentTime;
            return True;
        }
        return False;
    }
    method getElapsedTNT_0() {
        return JR.i64(JR.c('java::lang::System').currentTimeMillis_0() - $!jf_startTime);
    }
    method getElapsed_1($currentTime is copy) {
        return JR.i64($currentTime - $!jf_startTime);
    }
    method isElapsed_2($currentTime is copy, $time is copy) {
        if ((self.getElapsed_1($currentTime) > $time)) {
            return True;
        } else {
            return False;
        }
    }
    method isElapsedTNT_1($time is copy) {
        if ((self.getElapsedTNT_0() > $time)) {
            return True;
        } else {
            return False;
        }
    }
    method setStartTime_1($startTime is copy) {
        $!jf_startTime = $startTime;
    }
    method getStartTime_0() {
        return $!jf_startTime;
    }
    method setStartTimeTNT_0() {
        $!jf_startTime = JR.c('java::lang::System').currentTimeMillis_0();
    }
    method pause_0() {
        $!jf_elapsedTimeAtPause = self.getElapsedTNT_0();
        $!jf_startTime = JR.c('java::lang::Long').jsget_MAX_VALUE;
    }
    method resume_0() {
        if (($!jf_elapsedTimeAtPause != JR.c('java::lang::Long').jsget_MIN_VALUE)) {
            $!jf_startTime = JR.i64(JR.c('java::lang::System').currentTimeMillis_0() + $!jf_elapsedTimeAtPause);
            $!jf_elapsedTimeAtPause = JR.c('java::lang::Long').jsget_MIN_VALUE;
            self.setStartTimeTNT_0();
            return True;
        }
        return False;
    }
    method toStringAt_1($currentTime is copy) {
        my $elapsed = self.getElapsed_1($currentTime);
        if (($elapsed > 0)) {
            my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
            my $elapsedAsString = JR.c('java::lang::Long').toString_1($elapsed);
            return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($commonLabels.jf_START).appendlong_1($!jf_startTime).append_1($commonLabels.jf_CURRENT).appendlong_1($currentTime).append_1($commonLabels.jf_ELAPSED).append_1($elapsedAsString).toString_0();
        } else {
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        }
    }
    method toString_0() {
        my $currentTime = JR.c('java::lang::System').currentTimeMillis_0();
        my $elapsed = self.getElapsed_1($currentTime);
        if (($elapsed > 0)) {
            my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
            my $elapsedAsString = JR.c('java::lang::Long').toString_1($elapsed);
            return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($commonLabels.jf_START).appendlong_1($!jf_startTime).append_1($commonLabels.jf_CURRENT).appendlong_1($currentTime).append_1($commonLabels.jf_ELAPSED).append_1($elapsedAsString).toString_0();
        } else {
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        }
    }
}


JR.register('org::allbinary::time::TimeDelayHelper', org::allbinary::time::TimeDelayHelper);

