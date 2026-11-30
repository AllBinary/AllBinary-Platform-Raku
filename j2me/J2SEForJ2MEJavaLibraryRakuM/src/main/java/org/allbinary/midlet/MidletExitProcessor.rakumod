# Generated Code Do Not Modify
# package org.allbinary.midlet
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_MidletExitProcessor;

class org::allbinary::midlet::MidletExitProcessor is org::allbinary::canvas::Processor {
    has $.jf_midlet is rw = Any;

    submethod TWEAK() { $jci_MidletExitProcessor or org::allbinary::midlet::MidletExitProcessor.jclinit; }

    method jclinit() {
        return if $jci_MidletExitProcessor;
        $jci_MidletExitProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_MidletExitProcessor() {
        self;
    }
    method jinit_MidletExitProcessor_1($midlet is copy) {
        self.jinit_Processor_0();
        self.initFields_MidletExitProcessor();
        $!jf_midlet = $midlet;
        self;
    }
    method process_0() {
        JR.c('java::lang::System').exit_1(0);
    }
}


JR.register('org::allbinary::midlet::MidletExitProcessor', org::allbinary::midlet::MidletExitProcessor);

