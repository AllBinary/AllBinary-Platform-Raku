# Generated Code Do Not Modify
# package org.allbinary.logic.communication.java.vm.stats
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::java::vm::stats::JvmStatistics;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_JvmStatisticsMapping;

class org::allbinary::logic::communication::java::vm::stats::JvmStatisticsMapping is org::allbinary::logic::communication::java::vm::stats::JvmStatistics does org::allbinary::data::tables::TableMappingInterface {

    submethod TWEAK() { $jci_JvmStatisticsMapping or org::allbinary::logic::communication::java::vm::stats::JvmStatisticsMapping.jclinit; }

    method jclinit() {
        return if $jci_JvmStatisticsMapping;
        $jci_JvmStatisticsMapping = True;
        org::allbinary::logic::communication::java::vm::stats::JvmStatistics.jclinit;
    }

    method initFields_JvmStatisticsMapping() {
        self;
    }
    method jinit_JvmStatisticsMapping_0() {
        self.jinit_JvmStatistics_0();
        self.initFields_JvmStatisticsMapping();
        self;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_FREE_MEMORY_BYTES, self.getFreeMemoryBytesString_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_FREE_MEMORY_KILOBYTES, self.getFreeMemoryKilobytesString_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_FREE_MEMORY_MEGABYTES, self.getFreeMemoryMegabytesString_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_MAX_MEMORY_BYTES, self.getMaxMemoryBytesString_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_MAX_MEMORY_KILOBYTES, self.getMaxMemoryKilobytesString_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_MAX_MEMORY_MEGABYTES, self.getMaxMemoryMegabytesString_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_NUMBER_OF_THREADS, self.getNumberOfThreadsString_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_TOTAL_MEMORY_BYTES, self.getTotalMemoryBytesString_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_TOTAL_MEMORY_KILOBYTES, self.getTotalMemoryKilobytesString_0());
        $hashMap.put_2(JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_TOTAL_MEMORY_MEGABYTES, self.getTotalMemoryMegabytesString_0());
        return $hashMap;
    }
    method getKey_0() {
        return JR.c('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsData').jsget_NAME;
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.add_1(self.getFreeMemoryBytesString_0());
        $vector.add_1(self.getFreeMemoryKilobytesString_0());
        $vector.add_1(self.getFreeMemoryMegabytesString_0());
        $vector.add_1(self.getMaxMemoryBytesString_0());
        $vector.add_1(self.getMaxMemoryKilobytesString_0());
        $vector.add_1(self.getMaxMemoryMegabytesString_0());
        $vector.add_1(self.getNumberOfThreadsString_0());
        $vector.add_1(self.getTotalMemoryBytesString_0());
        $vector.add_1(self.getTotalMemoryKilobytesString_0());
        $vector.add_1(self.getTotalMemoryMegabytesString_0());
        return $vector;
    }
}


JR.register('org::allbinary::logic::communication::java::vm::stats::JvmStatisticsMapping', org::allbinary::logic::communication::java::vm::stats::JvmStatisticsMapping);

