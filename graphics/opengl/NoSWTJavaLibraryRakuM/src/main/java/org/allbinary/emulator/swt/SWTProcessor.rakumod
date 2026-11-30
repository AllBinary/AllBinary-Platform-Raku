# Generated Code Do Not Modify
# package org.allbinary.emulator.swt
use v6.d;
need JR;
need java::lang::Object;
my $jci_SWTProcessor;
my $jsf_SWTProcessor__instance = Any;

class org::allbinary::emulator::swt::SWTProcessor is java::lang::Object {
    has $.jf_runnable is rw = Any;

    submethod TWEAK() { $jci_SWTProcessor or org::allbinary::emulator::swt::SWTProcessor.jclinit; }

    method jclinit() {
        return if $jci_SWTProcessor;
        $jci_SWTProcessor = True;
        $jsf_SWTProcessor__instance = JR.c('org::allbinary::emulator::swt::SWTProcessor').new.jinit_SWTProcessor_0();
    }
    method jsget_instance() is rw { $jci_SWTProcessor or org::allbinary::emulator::swt::SWTProcessor.jclinit; $jsf_SWTProcessor__instance }

    method initFields_SWTProcessor() {
        $!jf_runnable = JR.c('org::allbinary::thread::NullRunnable').getInstance_0();
        self;
    }

    method jinit_SWTProcessor_0() {
        self.jinit_Object_0();
        self.initFields_SWTProcessor();
        self;
    }
    method getInstance_0() {
        $jci_SWTProcessor or org::allbinary::emulator::swt::SWTProcessor.jclinit;
        return $jsf_SWTProcessor__instance;
    }
    method process_1($display is copy) {
        $display.sleep_0();
    }
}


JR.register('org::allbinary::emulator::swt::SWTProcessor', org::allbinary::emulator::swt::SWTProcessor);

