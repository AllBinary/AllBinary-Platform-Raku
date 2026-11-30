# Generated Code Do Not Modify
# package org.allbinary.input.gyro
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::gyro::SensorGameUpdateProcessor;
my $jci_SingleSensorGameUpdateProcessor;

class org::allbinary::input::gyro::SingleSensorGameUpdateProcessor is org::allbinary::input::gyro::SensorGameUpdateProcessor {

    submethod TWEAK() { $jci_SingleSensorGameUpdateProcessor or org::allbinary::input::gyro::SingleSensorGameUpdateProcessor.jclinit; }

    method jclinit() {
        return if $jci_SingleSensorGameUpdateProcessor;
        $jci_SingleSensorGameUpdateProcessor = True;
        org::allbinary::input::gyro::SensorGameUpdateProcessor.jclinit;
    }

    method initFields_SingleSensorGameUpdateProcessor() {
        self;
    }

    method jinit_SingleSensorGameUpdateProcessor_0() {
        self.jinit_SensorGameUpdateProcessor_0();
        self.initFields_SingleSensorGameUpdateProcessor();
        self;
    }
    method process_1($anyType is copy) {
    }
    method sendNotifications_1($anyType is copy) {
    }
}


JR.register('org::allbinary::input::gyro::SingleSensorGameUpdateProcessor', org::allbinary::input::gyro::SingleSensorGameUpdateProcessor);

