# Generated Code Do Not Modify
# package org.allbinary.input.accelerometer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::gyro::AllBinaryOrientationSensor;
my $jci_NoAccelerometerSensor;

class org::allbinary::input::accelerometer::NoAccelerometerSensor is org::allbinary::input::gyro::AllBinaryOrientationSensor {

    submethod TWEAK() { $jci_NoAccelerometerSensor or org::allbinary::input::accelerometer::NoAccelerometerSensor.jclinit; }

    method jclinit() {
        return if $jci_NoAccelerometerSensor;
        $jci_NoAccelerometerSensor = True;
        org::allbinary::input::gyro::AllBinaryOrientationSensor.jclinit;
    }

    method initFields_NoAccelerometerSensor() {
        self;
    }
    method jinit_NoAccelerometerSensor_0() {
        self.jinit_AllBinaryOrientationSensor_0();
        self.initFields_NoAccelerometerSensor();
        self;
    }
    method getOrientation_0() {
        return JR.c('org::allbinary::logic::math::Orientation').jsget_NONE;
    }
    method onSensorChange_0() {
    }
}


JR.register('org::allbinary::input::accelerometer::NoAccelerometerSensor', org::allbinary::input::accelerometer::NoAccelerometerSensor);

