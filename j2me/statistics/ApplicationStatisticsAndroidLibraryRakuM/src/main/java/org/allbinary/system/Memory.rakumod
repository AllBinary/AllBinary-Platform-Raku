# Generated Code Do Not Modify
# package org.allbinary.system
use v6.d;
need JR;
need java::lang::Object;
my $jci_Memory;

class org::allbinary::system::Memory is java::lang::Object {

    submethod TWEAK() { $jci_Memory or org::allbinary::system::Memory.jclinit; }

    method jclinit() {
        return if $jci_Memory;
        $jci_Memory = True;
    }

    method initFields_Memory() {
        self;
    }

    method jinit_Memory_0() {
        self.jinit_Object_0();
        self.initFields_Memory();
        self;
    }
    method getInfo_0() {
        $jci_Memory or org::allbinary::system::Memory.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $maxUtilizedMemoryAvailable = JR.c('java::lang::Runtime').getRuntime_0().maxMemory_0();
        my $memoryUsed = JR.c('java::lang::Runtime').getRuntime_0().totalMemory_0();
        $stringBuffer.append_1('APK Memory: Available: ');
        $stringBuffer.appendlong_1($maxUtilizedMemoryAvailable);
        $stringBuffer.append_1('/');
        $stringBuffer.appendlong_1(JR.c('java::lang::Runtime').getRuntime_0().maxMemory_0());
        $stringBuffer.append_1(' Used: ');
        $stringBuffer.appendlong_1($memoryUsed);
        $stringBuffer.append_1(' Free: ');
        $stringBuffer.appendlong_1(JR.i64($maxUtilizedMemoryAvailable - $memoryUsed));
        $stringBuffer.append_1('/');
        $stringBuffer.appendlong_1(JR.i64(JR.c('java::lang::Runtime').getRuntime_0().maxMemory_0() - $memoryUsed));
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::system::Memory', org::allbinary::system::Memory);

