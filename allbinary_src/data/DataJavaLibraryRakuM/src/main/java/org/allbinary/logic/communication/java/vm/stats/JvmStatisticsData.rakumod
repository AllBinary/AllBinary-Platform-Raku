# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats
use v6.d;
need JR;
need java::lang::Object;
my $jci_JvmStatisticsData;
my $jsf_JvmStatisticsData__JVM_STATISTICS = 'JVM_STATISTICS_';
my $jsf_JvmStatisticsData__NAME = Any;
my $jsf_JvmStatisticsData__TOTAL_MEMORY_BYTES = Any;
my $jsf_JvmStatisticsData__TOTAL_MEMORY_KILOBYTES = Any;
my $jsf_JvmStatisticsData__TOTAL_MEMORY_MEGABYTES = Any;
my $jsf_JvmStatisticsData__FREE_MEMORY_BYTES = Any;
my $jsf_JvmStatisticsData__FREE_MEMORY_KILOBYTES = Any;
my $jsf_JvmStatisticsData__FREE_MEMORY_MEGABYTES = Any;
my $jsf_JvmStatisticsData__MAX_MEMORY_BYTES = Any;
my $jsf_JvmStatisticsData__MAX_MEMORY_KILOBYTES = Any;
my $jsf_JvmStatisticsData__MAX_MEMORY_MEGABYTES = Any;
my $jsf_JvmStatisticsData__NUMBER_OF_THREADS = Any;

class org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData is java::lang::Object {

    submethod TWEAK() { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; }

    method jclinit() {
        return if $jci_JvmStatisticsData;
        $jci_JvmStatisticsData = True;
        $jsf_JvmStatisticsData__NAME = (JR.s($jsf_JvmStatisticsData__JVM_STATISTICS) ~ JR.s('NAME'));
        $jsf_JvmStatisticsData__TOTAL_MEMORY_BYTES = (JR.s($jsf_JvmStatisticsData__JVM_STATISTICS) ~ JR.s('TOTAL_MEMORY_BYTES'));
        $jsf_JvmStatisticsData__TOTAL_MEMORY_KILOBYTES = (JR.s($jsf_JvmStatisticsData__JVM_STATISTICS) ~ JR.s('TOTAL_MEMORY_KILOBYTES'));
        $jsf_JvmStatisticsData__TOTAL_MEMORY_MEGABYTES = (JR.s($jsf_JvmStatisticsData__JVM_STATISTICS) ~ JR.s('TOTAL_MEMORY_MEGABYTES'));
        $jsf_JvmStatisticsData__FREE_MEMORY_BYTES = (JR.s($jsf_JvmStatisticsData__JVM_STATISTICS) ~ JR.s('FREE_MEMORY_BYTES'));
        $jsf_JvmStatisticsData__FREE_MEMORY_KILOBYTES = (JR.s($jsf_JvmStatisticsData__JVM_STATISTICS) ~ JR.s('FREE_MEMORY_KILOBYTES'));
        $jsf_JvmStatisticsData__FREE_MEMORY_MEGABYTES = (JR.s($jsf_JvmStatisticsData__JVM_STATISTICS) ~ JR.s('FREE_MEMORY_MEGABYTES'));
        $jsf_JvmStatisticsData__MAX_MEMORY_BYTES = (JR.s($jsf_JvmStatisticsData__JVM_STATISTICS) ~ JR.s('MAX_MEMORY_BYTES'));
        $jsf_JvmStatisticsData__MAX_MEMORY_KILOBYTES = (JR.s($jsf_JvmStatisticsData__JVM_STATISTICS) ~ JR.s('MAX_MEMORY_KILOBYTES'));
        $jsf_JvmStatisticsData__MAX_MEMORY_MEGABYTES = (JR.s($jsf_JvmStatisticsData__JVM_STATISTICS) ~ JR.s('MAX_MEMORY_MEGABYTES'));
        $jsf_JvmStatisticsData__NUMBER_OF_THREADS = (JR.s($jsf_JvmStatisticsData__JVM_STATISTICS) ~ JR.s('NUMBER_OF_THREADS'));
    }
    method jsget_JVM_STATISTICS() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__JVM_STATISTICS }
    method jsget_NAME() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__NAME }
    method jsget_TOTAL_MEMORY_BYTES() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__TOTAL_MEMORY_BYTES }
    method jsget_TOTAL_MEMORY_KILOBYTES() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__TOTAL_MEMORY_KILOBYTES }
    method jsget_TOTAL_MEMORY_MEGABYTES() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__TOTAL_MEMORY_MEGABYTES }
    method jsget_FREE_MEMORY_BYTES() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__FREE_MEMORY_BYTES }
    method jsget_FREE_MEMORY_KILOBYTES() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__FREE_MEMORY_KILOBYTES }
    method jsget_FREE_MEMORY_MEGABYTES() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__FREE_MEMORY_MEGABYTES }
    method jsget_MAX_MEMORY_BYTES() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__MAX_MEMORY_BYTES }
    method jsget_MAX_MEMORY_KILOBYTES() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__MAX_MEMORY_KILOBYTES }
    method jsget_MAX_MEMORY_MEGABYTES() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__MAX_MEMORY_MEGABYTES }
    method jsget_NUMBER_OF_THREADS() is rw { $jci_JvmStatisticsData or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData.jclinit; $jsf_JvmStatisticsData__NUMBER_OF_THREADS }

    method initFields_JvmStatisticsData() {
        self;
    }
    method jinit_JvmStatisticsData_0() {
        self.jinit_Object_0();
        self.initFields_JvmStatisticsData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData', org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData);

