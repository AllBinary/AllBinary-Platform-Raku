# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_SetAndRemoveProcessor;

class org::allbinary::game::ag::layer::hud::basic::SetAndRemoveProcessor is org::allbinary::canvas::Processor {
    has $.jf_updateMeasurementProcessor is rw = Any;

    submethod TWEAK() { $jci_SetAndRemoveProcessor or org::allbinary::game::ag::layer::hud::basic::SetAndRemoveProcessor.jclinit; }

    method jclinit() {
        return if $jci_SetAndRemoveProcessor;
        $jci_SetAndRemoveProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_SetAndRemoveProcessor() {
        self;
    }
    method jinit_SetAndRemoveProcessor_1($updateMeasurementProcessor is copy) {
        self.jinit_Processor_0();
        self.initFields_SetAndRemoveProcessor();
        $!jf_updateMeasurementProcessor = $updateMeasurementProcessor;
        self;
    }
    method process_0() {
        $!jf_updateMeasurementProcessor.setAndRemoveProcess_0();
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::SetAndRemoveProcessor', org::allbinary::game::ag::layer::hud::basic::SetAndRemoveProcessor);

