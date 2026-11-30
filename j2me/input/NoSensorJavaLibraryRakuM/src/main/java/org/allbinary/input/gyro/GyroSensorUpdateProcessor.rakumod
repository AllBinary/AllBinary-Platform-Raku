# Generated Code Do Not Modify
# package org.allbinary.input.gyro
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_GyroSensorUpdateProcessor;

class org::allbinary::input::gyro::GyroSensorUpdateProcessor is org::allbinary::canvas::Processor {

    submethod TWEAK() { $jci_GyroSensorUpdateProcessor or org::allbinary::input::gyro::GyroSensorUpdateProcessor.jclinit; }

    method jclinit() {
        return if $jci_GyroSensorUpdateProcessor;
        $jci_GyroSensorUpdateProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_GyroSensorUpdateProcessor() {
        self;
    }

    method jinit_GyroSensorUpdateProcessor_0() {
        self.jinit_Processor_0();
        self.initFields_GyroSensorUpdateProcessor();
        self;
    }
    method process_0() {
    }
}


JR.register('org::allbinary::input::gyro::GyroSensorUpdateProcessor', org::allbinary::input::gyro::GyroSensorUpdateProcessor);

