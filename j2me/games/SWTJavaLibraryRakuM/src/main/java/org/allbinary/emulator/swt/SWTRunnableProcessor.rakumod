# Generated Code Do Not Modify
# package org.allbinary.emulator.swt
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::emulator::swt::SWTProcessor;
my $jci_SWTRunnableProcessor;
my $jsf_SWTRunnableProcessor__instanceR = Any;

class org::allbinary::emulator::swt::SWTRunnableProcessor is org::allbinary::emulator::swt::SWTProcessor {

    submethod TWEAK() { $jci_SWTRunnableProcessor or org::allbinary::emulator::swt::SWTRunnableProcessor.jclinit; }

    method jclinit() {
        return if $jci_SWTRunnableProcessor;
        $jci_SWTRunnableProcessor = True;
        org::allbinary::emulator::swt::SWTProcessor.jclinit;
        $jsf_SWTRunnableProcessor__instanceR = JR.c('org::allbinary::emulator::swt::SWTRunnableProcessor').new.jinit_SWTRunnableProcessor_0();
    }
    method jsget_instanceR() is rw { $jci_SWTRunnableProcessor or org::allbinary::emulator::swt::SWTRunnableProcessor.jclinit; $jsf_SWTRunnableProcessor__instanceR }

    method initFields_SWTRunnableProcessor() {
        self;
    }
    method getInstance_0() {
        $jci_SWTRunnableProcessor or org::allbinary::emulator::swt::SWTRunnableProcessor.jclinit;
        return $jsf_SWTRunnableProcessor__instanceR;
    }
    method jinit_SWTRunnableProcessor_0() {
        self.jinit_SWTProcessor_0();
        self.initFields_SWTRunnableProcessor();
        self;
    }
    method process_1($display is copy) {
        self.jf_runnable.run_0();
    }
}


JR.register('org::allbinary::emulator::swt::SWTRunnableProcessor', org::allbinary::emulator::swt::SWTRunnableProcessor);

