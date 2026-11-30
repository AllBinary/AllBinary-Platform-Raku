# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats
use v6.d;
need JR;
need java::lang::Object;
my $jci_JvmStatistics;

class org::allbinary::logic::communication::java::vm::stats::JvmStatistics is java::lang::Object {
    has $.jf_runtime is rw = Any;

    submethod TWEAK() { $jci_JvmStatistics or org::allbinary::logic::communication::java::vm::stats::JvmStatistics.jclinit; }

    method jclinit() {
        return if $jci_JvmStatistics;
        $jci_JvmStatistics = True;
    }

    method initFields_JvmStatistics() {
        self;
    }
    method jinit_JvmStatistics_0() {
        self.jinit_Object_0();
        self.initFields_JvmStatistics();
        $!jf_runtime = JR.c('java::lang::Runtime').getRuntime_0();
        self;
    }
    method getFreeMemoryBytes_0() {
        return $!jf_runtime.freeMemory_0();
    }
    method getFreeMemoryKilobytes_0() {
        return JR.ldiv(self.getFreeMemoryBytes_0(), 1024);
    }
    method getFreeMemoryMegabytes_0() {
        return JR.ldiv(self.getFreeMemoryKilobytes_0(), 1024);
    }
    method getMaxMemoryBytes_0() {
        return $!jf_runtime.maxMemory_0();
    }
    method getMaxMemoryKilobytes_0() {
        return JR.ldiv(self.getMaxMemoryBytes_0(), 1024);
    }
    method getMaxMemoryMegabytes_0() {
        return JR.ldiv(self.getMaxMemoryKilobytes_0(), 1024);
    }
    method getTotalMemoryBytes_0() {
        return $!jf_runtime.totalMemory_0();
    }
    method getTotalMemoryKilobytes_0() {
        return JR.ldiv(self.getTotalMemoryBytes_0(), 1024);
    }
    method getTotalMemoryMegabytes_0() {
        return JR.ldiv(self.getTotalMemoryKilobytes_0(), 1024);
    }
    method getFreeMemoryBytesLong_0() {
        return self.getFreeMemoryBytes_0();
    }
    method getFreeMemoryKilobytesLong_0() {
        return self.getFreeMemoryKilobytes_0();
    }
    method getFreeMemoryMegabytesLong_0() {
        return self.getFreeMemoryMegabytes_0();
    }
    method getMaxMemoryBytesLong_0() {
        return self.getMaxMemoryBytes_0();
    }
    method getMaxMemoryKilobytesLong_0() {
        return self.getMaxMemoryKilobytes_0();
    }
    method getMaxMemoryMegabytesLong_0() {
        return self.getMaxMemoryMegabytes_0();
    }
    method getTotalMemoryBytesLong_0() {
        return self.getTotalMemoryBytes_0();
    }
    method getTotalMemoryKilobytesLong_0() {
        return self.getTotalMemoryKilobytes_0();
    }
    method getTotalMemoryMegabytesLong_0() {
        return self.getTotalMemoryMegabytes_0();
    }
    method getFreeMemoryBytesString_0() {
        return self.getFreeMemoryBytesLong_0().toString_0();
    }
    method getFreeMemoryKilobytesString_0() {
        return self.getFreeMemoryKilobytesLong_0().toString_0();
    }
    method getFreeMemoryMegabytesString_0() {
        return self.getFreeMemoryMegabytesLong_0().toString_0();
    }
    method getMaxMemoryBytesString_0() {
        return self.getMaxMemoryBytesLong_0().toString_0();
    }
    method getMaxMemoryKilobytesString_0() {
        return self.getMaxMemoryKilobytesLong_0().toString_0();
    }
    method getMaxMemoryMegabytesString_0() {
        return self.getMaxMemoryMegabytesLong_0().toString_0();
    }
    method getTotalMemoryBytesString_0() {
        return self.getTotalMemoryBytesLong_0().toString_0();
    }
    method getTotalMemoryKilobytesString_0() {
        return self.getTotalMemoryKilobytesLong_0().toString_0();
    }
    method getTotalMemoryMegabytesString_0() {
        return self.getTotalMemoryMegabytesLong_0().toString_0();
    }
    method getNumberOfThreads_0() {
        return JR.c('java::lang::Thread').activeCount_0();
    }
    method getNumberOfThreadsLong_0() {
        return self.getNumberOfThreads_0();
    }
    method getNumberOfThreadsString_0() {
        return self.getNumberOfThreadsLong_0().toString_0();
    }
    method collectGarbage_0() {
        $!jf_runtime.gc_0();
    }
}


JR.register('org::allbinary::logic::communication::java::vm::stats::JvmStatistics', org::allbinary::logic::communication::java::vm::stats::JvmStatistics);

