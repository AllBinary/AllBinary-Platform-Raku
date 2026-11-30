# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_NextUnremoveableProcessor;

class org::allbinary::game::ag::layer::hud::basic::NextUnremoveableProcessor is org::allbinary::canvas::Processor {
    has $.jf_updateMeasurementProcessor is rw = Any;

    submethod TWEAK() { $jci_NextUnremoveableProcessor or org::allbinary::game::ag::layer::hud::basic::NextUnremoveableProcessor.jclinit; }

    method jclinit() {
        return if $jci_NextUnremoveableProcessor;
        $jci_NextUnremoveableProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_NextUnremoveableProcessor() {
        self;
    }
    method jinit_NextUnremoveableProcessor_1($updateMeasurementProcessor is copy) {
        self.jinit_Processor_0();
        self.initFields_NextUnremoveableProcessor();
        $!jf_updateMeasurementProcessor = $updateMeasurementProcessor;
        self;
    }
    method process_0() {
        $!jf_updateMeasurementProcessor.setNextUnremoveableProcess_0();
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::NextUnremoveableProcessor', org::allbinary::game::ag::layer::hud::basic::NextUnremoveableProcessor);

