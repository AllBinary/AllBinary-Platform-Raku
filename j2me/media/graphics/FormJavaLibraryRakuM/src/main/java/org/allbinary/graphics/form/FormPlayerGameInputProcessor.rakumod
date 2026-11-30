# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_FormPlayerGameInputProcessor;

class org::allbinary::graphics::form::FormPlayerGameInputProcessor is org::allbinary::canvas::Processor {
    has $.jf_playerGameInputCompositeInterface is rw = Any;

    submethod TWEAK() { $jci_FormPlayerGameInputProcessor or org::allbinary::graphics::form::FormPlayerGameInputProcessor.jclinit; }

    method jclinit() {
        return if $jci_FormPlayerGameInputProcessor;
        $jci_FormPlayerGameInputProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_FormPlayerGameInputProcessor() {
        self;
    }
    method jinit_FormPlayerGameInputProcessor_1($playerGameInputCompositeInterface is copy) {
        self.jinit_Processor_0();
        self.initFields_FormPlayerGameInputProcessor();
        $!jf_playerGameInputCompositeInterface = $playerGameInputCompositeInterface;
        self;
    }
    method process_0() {
        $!jf_playerGameInputCompositeInterface.getPlayerGameInput_0().update_0();
    }
}


JR.register('org::allbinary::graphics::form::FormPlayerGameInputProcessor', org::allbinary::graphics::form::FormPlayerGameInputProcessor);

