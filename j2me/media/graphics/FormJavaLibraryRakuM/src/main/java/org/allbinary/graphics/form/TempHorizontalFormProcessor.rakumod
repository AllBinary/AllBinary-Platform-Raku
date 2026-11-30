# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_TempHorizontalFormProcessor;

class org::allbinary::graphics::form::TempHorizontalFormProcessor is org::allbinary::canvas::Processor {
    has $.jf_scrollCurrentSelectionForm is rw = Any;

    submethod TWEAK() { $jci_TempHorizontalFormProcessor or org::allbinary::graphics::form::TempHorizontalFormProcessor.jclinit; }

    method jclinit() {
        return if $jci_TempHorizontalFormProcessor;
        $jci_TempHorizontalFormProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_TempHorizontalFormProcessor() {
        self;
    }
    method jinit_TempHorizontalFormProcessor_1($scrollCurrentSelectionForm is copy) {
        self.jinit_Processor_0();
        self.initFields_TempHorizontalFormProcessor();
        $!jf_scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        self;
    }
    method process_0() {
        $!jf_scrollCurrentSelectionForm.processTempHorizontalForm_0();
        $!jf_scrollCurrentSelectionForm.jf_processor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
    }
}


JR.register('org::allbinary::graphics::form::TempHorizontalFormProcessor', org::allbinary::graphics::form::TempHorizontalFormProcessor);

