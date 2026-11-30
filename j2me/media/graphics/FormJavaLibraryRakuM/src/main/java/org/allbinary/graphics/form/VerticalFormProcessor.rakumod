# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_VerticalFormProcessor;

class org::allbinary::graphics::form::VerticalFormProcessor is org::allbinary::canvas::Processor {
    has $.jf_scrollCurrentSelectionForm is rw = Any;

    submethod TWEAK() { $jci_VerticalFormProcessor or org::allbinary::graphics::form::VerticalFormProcessor.jclinit; }

    method jclinit() {
        return if $jci_VerticalFormProcessor;
        $jci_VerticalFormProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_VerticalFormProcessor() {
        self;
    }
    method jinit_VerticalFormProcessor_1($scrollCurrentSelectionForm is copy) {
        self.jinit_Processor_0();
        self.initFields_VerticalFormProcessor();
        $!jf_scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        self;
    }
    method process_0() {
        $!jf_scrollCurrentSelectionForm.processVerticalForm_0();
        $!jf_scrollCurrentSelectionForm.jf_processor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
    }
}


JR.register('org::allbinary::graphics::form::VerticalFormProcessor', org::allbinary::graphics::form::VerticalFormProcessor);

