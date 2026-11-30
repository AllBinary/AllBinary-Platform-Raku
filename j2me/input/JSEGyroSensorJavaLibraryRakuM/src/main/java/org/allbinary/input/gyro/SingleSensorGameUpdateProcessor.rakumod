# Generated Code Do Not Modify
# package org.allbinary.input.gyro
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::gyro::SensorGameUpdateProcessor;
my $jci_SingleSensorGameUpdateProcessor;

class org::allbinary::input::gyro::SingleSensorGameUpdateProcessor is org::allbinary::input::gyro::SensorGameUpdateProcessor {
    has $.jf_accelerometerSensorUpdateProcessor is rw = Any;
    has $.jf_gyroSensorUpdateProcessor is rw = Any;

    submethod TWEAK() { $jci_SingleSensorGameUpdateProcessor or org::allbinary::input::gyro::SingleSensorGameUpdateProcessor.jclinit; }

    method jclinit() {
        return if $jci_SingleSensorGameUpdateProcessor;
        $jci_SingleSensorGameUpdateProcessor = True;
        org::allbinary::input::gyro::SensorGameUpdateProcessor.jclinit;
    }

    method initFields_SingleSensorGameUpdateProcessor() {
        $!jf_accelerometerSensorUpdateProcessor = JR.c('org::allbinary::input::gyro::AccelerometerSensorUpdateProcessor').new.jinit_AccelerometerSensorUpdateProcessor_0();
        $!jf_gyroSensorUpdateProcessor = JR.c('org::allbinary::input::gyro::GyroSensorUpdateProcessor').new.jinit_GyroSensorUpdateProcessor_0();
        self;
    }

    method jinit_SingleSensorGameUpdateProcessor_0() {
        self.jinit_SensorGameUpdateProcessor_0();
        self.initFields_SingleSensorGameUpdateProcessor();
        self;
    }
    method process_1($anyType is copy) {
        self.setNoSensors_0();
    }
    method sendNotifications_1($anyType is copy) {
    }
}


JR.register('org::allbinary::input::gyro::SingleSensorGameUpdateProcessor', org::allbinary::input::gyro::SingleSensorGameUpdateProcessor);

