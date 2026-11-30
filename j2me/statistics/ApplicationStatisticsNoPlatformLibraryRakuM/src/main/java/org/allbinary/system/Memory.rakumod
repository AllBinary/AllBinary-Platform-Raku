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
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::system::Memory', org::allbinary::system::Memory);

