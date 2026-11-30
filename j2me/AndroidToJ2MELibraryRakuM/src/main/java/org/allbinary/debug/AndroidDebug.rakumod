# Generated Code Do Not Modify
# package org.allbinary.debug
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::debug::DebugInterface;
my $jci_AndroidDebug;

class org::allbinary::debug::AndroidDebug is java::lang::Object does org::allbinary::debug::DebugInterface {
    has $.jf_startTime is rw = 0;
    has $.jf_running is rw = False;
    has $.jf_bufferSize is rw = 0;

    submethod TWEAK() { $jci_AndroidDebug or org::allbinary::debug::AndroidDebug.jclinit; }

    method jclinit() {
        return if $jci_AndroidDebug;
        $jci_AndroidDebug = True;
    }

    method initFields_AndroidDebug() {
        $!jf_startTime = JR.c('java::lang::Long').jsget_MAX_VALUE;
        $!jf_running = False;
        $!jf_bufferSize = JR.i32(JR.i32(32 * 1024) * 1024);
        self;
    }

    method jinit_AndroidDebug_0() {
        self.jinit_Object_0();
        self.initFields_AndroidDebug();
        self;
    }
    method start_0() {
        self.setStartTime_1(JR.c('java::lang::System').currentTimeMillis_0());
        JR.c('android::os::Debug').startMethodTracing_2('trace', $!jf_bufferSize);
        self.setRunning_1(True);
    }
    method stop_0() {
        $!jf_startTime = JR.c('java::lang::Long').jsget_MAX_VALUE;
        JR.c('android::os::Debug').stopMethodTracing_0();
        self.setRunning_1(False);
    }
    method getMaxTime_0() {
        return 120000;
    }
    method setStartTime_1($startTime is copy) {
        $!jf_startTime = $startTime;
    }
    method getStartTime_0() {
        return $!jf_startTime;
    }
    method setRunning_1($running is copy) {
        $!jf_running = $running;
    }
    method isRunning_0() {
        return $!jf_running;
    }
}


JR.register('org::allbinary::debug::AndroidDebug', org::allbinary::debug::AndroidDebug);

