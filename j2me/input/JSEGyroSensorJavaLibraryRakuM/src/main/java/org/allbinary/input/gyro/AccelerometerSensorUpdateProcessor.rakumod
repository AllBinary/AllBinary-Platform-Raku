# Generated Code Do Not Modify
# package org.allbinary.input.gyro
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::canvas::Processor;
my $jci_AccelerometerSensorUpdateProcessor;

class org::allbinary::input::gyro::AccelerometerSensorUpdateProcessor is org::allbinary::canvas::Processor {

    submethod TWEAK() { $jci_AccelerometerSensorUpdateProcessor or org::allbinary::input::gyro::AccelerometerSensorUpdateProcessor.jclinit; }

    method jclinit() {
        return if $jci_AccelerometerSensorUpdateProcessor;
        $jci_AccelerometerSensorUpdateProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_AccelerometerSensorUpdateProcessor() {
        self;
    }

    method jinit_AccelerometerSensorUpdateProcessor_0() {
        self.jinit_Processor_0();
        self.initFields_AccelerometerSensorUpdateProcessor();
        self;
    }
    method process_0() {
        my $sensorFeatureFactory = JR.c('org::allbinary::game::configuration::feature::SensorFeatureFactory').getInstance_0();
        if (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1($sensorFeatureFactory.jf_ORIENTATION_SENSORS)) {
            JR.c('org::allbinary::input::accelerometer::AccelerometerSensorFactory').getInstance_0().setCompleteMotionGestureInputEventListener_1(JR.c('org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener').new.jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0());
        } elsif (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1($sensorFeatureFactory.jf_SIMULATED_ORIENTATION_SENSORS)) {
            JR.c('org::allbinary::input::accelerometer::AccelerometerSensorFactory').getInstance_0().setCompleteMotionGestureInputEventListener_1(JR.c('org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener').new.jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0());
        } elsif (JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0().isFeature_1($sensorFeatureFactory.jf_NO_ORIENTATION)) {
            JR.c('org::allbinary::input::accelerometer::AccelerometerSensorFactory').getInstance_0().setCompleteMotionGestureInputEventListener_1(JR.c('org::allbinary::game::input::motion::action::NoCompleteMotionGestureInputEventListener').getInstance_0());
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Sensor Feature Not Set'));
        }
    }
}


JR.register('org::allbinary::input::gyro::AccelerometerSensorUpdateProcessor', org::allbinary::input::gyro::AccelerometerSensorUpdateProcessor);

