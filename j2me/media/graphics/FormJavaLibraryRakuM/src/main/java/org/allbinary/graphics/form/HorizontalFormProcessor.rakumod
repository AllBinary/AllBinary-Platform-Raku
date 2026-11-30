# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_HorizontalFormProcessor;

class org::allbinary::graphics::form::HorizontalFormProcessor is org::allbinary::canvas::Processor {
    has $.jf_scrollCurrentSelectionForm is rw = Any;

    submethod TWEAK() { $jci_HorizontalFormProcessor or org::allbinary::graphics::form::HorizontalFormProcessor.jclinit; }

    method jclinit() {
        return if $jci_HorizontalFormProcessor;
        $jci_HorizontalFormProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_HorizontalFormProcessor() {
        self;
    }
    method jinit_HorizontalFormProcessor_1($scrollCurrentSelectionForm is copy) {
        self.jinit_Processor_0();
        self.initFields_HorizontalFormProcessor();
        $!jf_scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        self;
    }
    method process_0() {
        $!jf_scrollCurrentSelectionForm.processHorizontalForm_0();
        $!jf_scrollCurrentSelectionForm.jf_processor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
    }
}


JR.register('org::allbinary::graphics::form::HorizontalFormProcessor', org::allbinary::graphics::form::HorizontalFormProcessor);

