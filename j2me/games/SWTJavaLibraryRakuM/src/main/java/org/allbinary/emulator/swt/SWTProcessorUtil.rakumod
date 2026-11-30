# Generated Code Do Not Modify
# package org.allbinary.emulator.swt
use v6.d;
need JR;
need java::lang::Object;
my $jci_SWTProcessorUtil;
my $jsf_SWTProcessorUtil__instance = Any;

class org::allbinary::emulator::swt::SWTProcessorUtil is java::lang::Object {
    has $.jf_swtProcessor is rw = Any;

    submethod TWEAK() { $jci_SWTProcessorUtil or org::allbinary::emulator::swt::SWTProcessorUtil.jclinit; }

    method jclinit() {
        return if $jci_SWTProcessorUtil;
        $jci_SWTProcessorUtil = True;
        $jsf_SWTProcessorUtil__instance = JR.c('org::allbinary::emulator::swt::SWTProcessorUtil').new.jinit_SWTProcessorUtil_0();
    }
    method jsget_instance() is rw { $jci_SWTProcessorUtil or org::allbinary::emulator::swt::SWTProcessorUtil.jclinit; $jsf_SWTProcessorUtil__instance }

    method initFields_SWTProcessorUtil() {
        $!jf_swtProcessor = JR.c('org::allbinary::emulator::swt::SWTProcessor').getInstance_0();
        self;
    }

    method jinit_SWTProcessorUtil_0() {
        self.jinit_Object_0();
        self.initFields_SWTProcessorUtil();
        self;
    }
    method getInstance_0() {
        $jci_SWTProcessorUtil or org::allbinary::emulator::swt::SWTProcessorUtil.jclinit;
        return $jsf_SWTProcessorUtil__instance;
    }
}


JR.register('org::allbinary::emulator::swt::SWTProcessorUtil', org::allbinary::emulator::swt::SWTProcessorUtil);

