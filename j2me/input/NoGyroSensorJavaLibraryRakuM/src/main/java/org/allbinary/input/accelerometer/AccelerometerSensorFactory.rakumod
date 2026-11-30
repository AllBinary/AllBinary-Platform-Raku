# Generated Code Do Not Modify
# package org.allbinary.input.accelerometer
use v6.d;
need JR;
need java::lang::Object;
my $jci_AccelerometerSensorFactory;
my $jsf_AccelerometerSensorFactory__allBinaryAccelerometerSensor = Any;

class org::allbinary::input::accelerometer::AccelerometerSensorFactory is java::lang::Object {

    submethod TWEAK() { $jci_AccelerometerSensorFactory or org::allbinary::input::accelerometer::AccelerometerSensorFactory.jclinit; }

    method jclinit() {
        return if $jci_AccelerometerSensorFactory;
        $jci_AccelerometerSensorFactory = True;
        $jsf_AccelerometerSensorFactory__allBinaryAccelerometerSensor = JR.c('org::allbinary::input::gyro::AllBinaryOrientationSensor').jsget_NULL_ALLBINARY_ORIENTATION_SENSOR;
    }
    method jsget_allBinaryAccelerometerSensor() is rw { $jci_AccelerometerSensorFactory or org::allbinary::input::accelerometer::AccelerometerSensorFactory.jclinit; $jsf_AccelerometerSensorFactory__allBinaryAccelerometerSensor }

    method initFields_AccelerometerSensorFactory() {
        self;
    }

    method jinit_AccelerometerSensorFactory_0() {
        self.jinit_Object_0();
        self.initFields_AccelerometerSensorFactory();
        self;
    }
    method init_0() {
        $jci_AccelerometerSensorFactory or org::allbinary::input::accelerometer::AccelerometerSensorFactory.jclinit;
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $sensorFeatureFactory = JR.c('org::allbinary::game::configuration::feature::SensorFeatureFactory').getInstance_0();
        if ($features.isFeature_1($sensorFeatureFactory.jf_ORIENTATION_SENSORS)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Orientation Sensors'));
        } elsif ($features.isFeature_1($sensorFeatureFactory.jf_SIMULATED_ORIENTATION_SENSORS)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Simulation Sensors'));
        } elsif ($features.isFeature_1($sensorFeatureFactory.jf_NO_ORIENTATION)) {
            $jsf_AccelerometerSensorFactory__allBinaryAccelerometerSensor = JR.c('org::allbinary::input::accelerometer::NoAccelerometerSensor').new.jinit_NoAccelerometerSensor_0();
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Such SensorFeature'));
        }
    }
    method getInstance_0() {
        $jci_AccelerometerSensorFactory or org::allbinary::input::accelerometer::AccelerometerSensorFactory.jclinit;
        return $jsf_AccelerometerSensorFactory__allBinaryAccelerometerSensor;
    }
}


JR.register('org::allbinary::input::accelerometer::AccelerometerSensorFactory', org::allbinary::input::accelerometer::AccelerometerSensorFactory);

