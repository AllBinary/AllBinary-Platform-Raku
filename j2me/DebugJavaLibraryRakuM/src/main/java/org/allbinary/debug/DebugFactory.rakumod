# Generated Code Do Not Modify
# package org.allbinary.debug
use v6.d;
need JR;
need java::lang::Object;
my $jci_DebugFactory;

class org::allbinary::debug::DebugFactory is java::lang::Object {

    submethod TWEAK() { $jci_DebugFactory or org::allbinary::debug::DebugFactory.jclinit; }

    method jclinit() {
        return if $jci_DebugFactory;
        $jci_DebugFactory = True;
    }

    method initFields_DebugFactory() {
        self;
    }

    method jinit_DebugFactory_0() {
        self.jinit_Object_0();
        self.initFields_DebugFactory();
        self;
    }
    method getInstance_0() {
        $jci_DebugFactory or org::allbinary::debug::DebugFactory.jclinit;
        return JR.c('org::allbinary::debug::NoDebug').getInstance_0();
    }
}


JR.register('org::allbinary::debug::DebugFactory', org::allbinary::debug::DebugFactory);

