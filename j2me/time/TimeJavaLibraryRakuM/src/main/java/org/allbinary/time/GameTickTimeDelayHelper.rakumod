# Generated Code Do Not Modify
# package org.allbinary.time
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameTickTimeDelayHelper;

class org::allbinary::time::GameTickTimeDelayHelper is java::lang::Object {
    has $.jf_timeDelta is rw = 0;
    has $.jf_startTime is rw = 0;
    has $.jf_lastStartTime is rw = 0;

    submethod TWEAK() { $jci_GameTickTimeDelayHelper or org::allbinary::time::GameTickTimeDelayHelper.jclinit; }

    method jclinit() {
        return if $jci_GameTickTimeDelayHelper;
        $jci_GameTickTimeDelayHelper = True;
    }

    method initFields_GameTickTimeDelayHelper() {
        self;
    }
    method jinit_GameTickTimeDelayHelper_1($startTime is copy) {
        self.jinit_Object_0();
        self.initFields_GameTickTimeDelayHelper();
        $!jf_startTime = $startTime;
        $!jf_lastStartTime = 0;
        self;
    }
    method setStartTime_0() {
        $!jf_startTime = JR.c('java::lang::System').currentTimeMillis_0();
        return $!jf_startTime;
    }
    method loop_0() {
        if (($!jf_lastStartTime == JR.c('java::lang::Long').jsget_MIN_VALUE)) {
            $!jf_timeDelta = 0;
        } else {
            $!jf_timeDelta = JR.i64(JR.c('java::lang::System').currentTimeMillis_0() - $!jf_lastStartTime);
        }
    }
    method getTimeFromStart_0() {
        return JR.i64($!jf_startTime - $!jf_lastStartTime);
    }
}


JR.register('org::allbinary::time::GameTickTimeDelayHelper', org::allbinary::time::GameTickTimeDelayHelper);

