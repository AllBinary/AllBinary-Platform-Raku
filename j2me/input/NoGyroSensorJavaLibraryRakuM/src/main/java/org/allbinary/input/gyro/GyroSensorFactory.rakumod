# Generated Code Do Not Modify
# package org.allbinary.input.gyro
use v6.d;
need JR;
need java::lang::Object;
my $jci_GyroSensorFactory;
my $jsf_GyroSensorFactory__allBinaryGyroSensor = Any;

class org::allbinary::input::gyro::GyroSensorFactory is java::lang::Object {

    submethod TWEAK() { $jci_GyroSensorFactory or org::allbinary::input::gyro::GyroSensorFactory.jclinit; }

    method jclinit() {
        return if $jci_GyroSensorFactory;
        $jci_GyroSensorFactory = True;
        $jsf_GyroSensorFactory__allBinaryGyroSensor = JR.c('org::allbinary::input::gyro::AllBinaryOrientationSensor').jsget_NULL_ALLBINARY_ORIENTATION_SENSOR;
    }
    method jsget_allBinaryGyroSensor() is rw { $jci_GyroSensorFactory or org::allbinary::input::gyro::GyroSensorFactory.jclinit; $jsf_GyroSensorFactory__allBinaryGyroSensor }

    method initFields_GyroSensorFactory() {
        self;
    }

    method jinit_GyroSensorFactory_0() {
        self.jinit_Object_0();
        self.initFields_GyroSensorFactory();
        self;
    }
    method init_0() {
        $jci_GyroSensorFactory or org::allbinary::input::gyro::GyroSensorFactory.jclinit;
        $jsf_GyroSensorFactory__allBinaryGyroSensor = JR.c('org::allbinary::input::gyro::NoGyroSensor').new.jinit_NoGyroSensor_0();
    }
    method getInstance_0() {
        $jci_GyroSensorFactory or org::allbinary::input::gyro::GyroSensorFactory.jclinit;
        return $jsf_GyroSensorFactory__allBinaryGyroSensor;
    }
}


JR.register('org::allbinary::input::gyro::GyroSensorFactory', org::allbinary::input::gyro::GyroSensorFactory);

