# Generated Code Do Not Modify
# package org.allbinary.init
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::init::InitInterface;
my $jci_Init;

class org::allbinary::init::Init is java::lang::Object does org::allbinary::init::InitInterface {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_Init or org::allbinary::init::Init.jclinit; }

    method jclinit() {
        return if $jci_Init;
        $jci_Init = True;
    }

    method initFields_Init() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_Init_0() {
        self.jinit_Object_0();
        self.initFields_Init();
        self;
    }
    method init_0() {
    }
}


JR.register('org::allbinary::init::Init', org::allbinary::init::Init);

