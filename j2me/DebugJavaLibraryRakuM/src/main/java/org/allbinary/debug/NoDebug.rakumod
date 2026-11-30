# Generated Code Do Not Modify
# package org.allbinary.debug
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::debug::DebugInterface;
my $jci_NoDebug;
my $jsf_NoDebug__SINGLETON = Any;

class org::allbinary::debug::NoDebug is java::lang::Object does org::allbinary::debug::DebugInterface {

    submethod TWEAK() { $jci_NoDebug or org::allbinary::debug::NoDebug.jclinit; }

    method jclinit() {
        return if $jci_NoDebug;
        $jci_NoDebug = True;
        $jsf_NoDebug__SINGLETON = JR.c('org::allbinary::debug::NoDebug').new.jinit_NoDebug_0();
    }
    method jsget_SINGLETON() is rw { $jci_NoDebug or org::allbinary::debug::NoDebug.jclinit; $jsf_NoDebug__SINGLETON }

    method initFields_NoDebug() {
        self;
    }

    method jinit_NoDebug_0() {
        self.jinit_Object_0();
        self.initFields_NoDebug();
        self;
    }
    method getInstance_0() {
        $jci_NoDebug or org::allbinary::debug::NoDebug.jclinit;
        return $jsf_NoDebug__SINGLETON;
    }
    method start_0() {
    }
    method stop_0() {
    }
    method getMaxTime_0() {
        return 10000;
    }
    method getStartTime_0() {
        return 0;
    }
    method isRunning_0() {
        return False;
    }
}


JR.register('org::allbinary::debug::NoDebug', org::allbinary::debug::NoDebug);

