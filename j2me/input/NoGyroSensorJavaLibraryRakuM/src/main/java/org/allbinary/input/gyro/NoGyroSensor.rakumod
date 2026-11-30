# Generated Code Do Not Modify
# package org.allbinary.input.gyro
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::gyro::AllBinaryOrientationSensor;
need org::allbinary::input::AllBinarySensorListener;
my $jci_NoGyroSensor;

class org::allbinary::input::gyro::NoGyroSensor is org::allbinary::input::gyro::AllBinaryOrientationSensor does org::allbinary::input::AllBinarySensorListener {

    submethod TWEAK() { $jci_NoGyroSensor or org::allbinary::input::gyro::NoGyroSensor.jclinit; }

    method jclinit() {
        return if $jci_NoGyroSensor;
        $jci_NoGyroSensor = True;
        org::allbinary::input::gyro::AllBinaryOrientationSensor.jclinit;
    }

    method initFields_NoGyroSensor() {
        self;
    }
    method jinit_NoGyroSensor_0() {
        self.jinit_AllBinaryOrientationSensor_0();
        self.initFields_NoGyroSensor();
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        self;
    }
    method getOrientation_0() {
        return JR.c('org::allbinary::logic::math::Orientation').jsget_NONE;
    }
    method onSensorChange_0() {
    }
}


JR.register('org::allbinary::input::gyro::NoGyroSensor', org::allbinary::input::gyro::NoGyroSensor);

