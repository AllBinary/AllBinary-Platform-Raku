# Generated Code Do Not Modify
# package org.allbinary.input.gyro
use v6.d;
need JR;
need java::lang::Object;
my $jci_SensorGameUpdateProcessor;

class org::allbinary::input::gyro::SensorGameUpdateProcessor is java::lang::Object {
    has $.jf_inputSensor is rw = Any;

    submethod TWEAK() { $jci_SensorGameUpdateProcessor or org::allbinary::input::gyro::SensorGameUpdateProcessor.jclinit; }

    method jclinit() {
        return if $jci_SensorGameUpdateProcessor;
        $jci_SensorGameUpdateProcessor = True;
    }

    method initFields_SensorGameUpdateProcessor() {
        self;
    }

    method jinit_SensorGameUpdateProcessor_0() {
        self.jinit_Object_0();
        self.initFields_SensorGameUpdateProcessor();
        self;
    }
    method setInputSensor_1($inputSensor is copy) {
        $!jf_inputSensor = $inputSensor;
    }
    method getInputSensor_0() {
        return $!jf_inputSensor;
    }
    method process_1($anyType is copy) {
    }
    method sendNotifications_1($anyType is copy) {
    }
    method isAnySensor_0() {
        if ((JR.same($!jf_inputSensor, JR.c('org::allbinary::input::NoAllBinarySensor').getInstance_0()))) {
            return False;
        } else {
            return True;
        }
    }
    method setNoSensors_0() {
        JR.c('org::allbinary::input::gyro::GyroSensorFactory').getInstance_0().setCompleteMotionGestureInputEventListener_1(JR.c('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener').getInstance_0());
        JR.c('org::allbinary::input::accelerometer::AccelerometerSensorFactory').getInstance_0().setCompleteMotionGestureInputEventListener_1(JR.c('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener').getInstance_0());
        self.setInputSensor_1(JR.c('org::allbinary::input::NoAllBinarySensor').getInstance_0());
    }
}


JR.register('org::allbinary::input::gyro::SensorGameUpdateProcessor', org::allbinary::input::gyro::SensorGameUpdateProcessor);

