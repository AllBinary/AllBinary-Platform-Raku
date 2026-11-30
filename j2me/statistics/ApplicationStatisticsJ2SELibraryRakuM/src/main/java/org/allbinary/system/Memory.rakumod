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
        $stringBuffer.append_1('Memory: Free: ');
        $stringBuffer.appendlong_1(JR.c('java::lang::Runtime').getRuntime_0().freeMemory_0());
        $stringBuffer.append_1(' Max: ');
        $stringBuffer.appendlong_1(JR.c('java::lang::Runtime').getRuntime_0().maxMemory_0());
        $stringBuffer.append_1(' Total: ');
        $stringBuffer.appendlong_1(JR.c('java::lang::Runtime').getRuntime_0().totalMemory_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::system::Memory', org::allbinary::system::Memory);

