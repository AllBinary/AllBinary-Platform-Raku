# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_SensorFeatureFactory;
my $jsf_SensorFeatureFactory__instance = Any;

class org::allbinary::game::configuration::feature::SensorFeatureFactory is java::lang::Object {
    has $.jf_NO_ORIENTATION is rw = Any;
    has $.jf_ORIENTATION_SENSORS is rw = Any;
    has $.jf_SIMULATED_ORIENTATION_SENSORS is rw = Any;
    has $.jf_YAW is rw = Any;
    has $.jf_YAW_MINUS_RIGHT_PLUS_LEFT is rw = Any;
    has $.jf_YAW_MINUS_LEFT_PLUS_RIGHT is rw = Any;
    has $.jf_PITCH is rw = Any;
    has $.jf_ROLL is rw = Any;

    submethod TWEAK() { $jci_SensorFeatureFactory or org::allbinary::game::configuration::feature::SensorFeatureFactory.jclinit; }

    method jclinit() {
        return if $jci_SensorFeatureFactory;
        $jci_SensorFeatureFactory = True;
        $jsf_SensorFeatureFactory__instance = JR.c('org::allbinary::game::configuration::feature::SensorFeatureFactory').new.jinit_SensorFeatureFactory_0();
    }
    method jsget_instance() is rw { $jci_SensorFeatureFactory or org::allbinary::game::configuration::feature::SensorFeatureFactory.jclinit; $jsf_SensorFeatureFactory__instance }

    method initFields_SensorFeatureFactory() {
        $!jf_NO_ORIENTATION = JR.c('org::allbinary::game::configuration::feature::SensorFeature').new.jinit_SensorFeature_1('No Orientation');
        $!jf_ORIENTATION_SENSORS = JR.c('org::allbinary::game::configuration::feature::SensorFeature').new.jinit_SensorFeature_1('Orientation Sensors');
        $!jf_SIMULATED_ORIENTATION_SENSORS = JR.c('org::allbinary::game::configuration::feature::SensorFeature').new.jinit_SensorFeature_1('Simulated Orientation Sensors');
        $!jf_YAW = JR.c('org::allbinary::game::configuration::feature::SensorFeature').new.jinit_SensorFeature_1('Yaw');
        $!jf_YAW_MINUS_RIGHT_PLUS_LEFT = JR.c('org::allbinary::game::configuration::feature::SensorFeature').new.jinit_SensorFeature_1('Yaw -Right +Left');
        $!jf_YAW_MINUS_LEFT_PLUS_RIGHT = JR.c('org::allbinary::game::configuration::feature::SensorFeature').new.jinit_SensorFeature_1('Yaw -Left +Right ');
        $!jf_PITCH = JR.c('org::allbinary::game::configuration::feature::SensorFeature').new.jinit_SensorFeature_1('Pitch');
        $!jf_ROLL = JR.c('org::allbinary::game::configuration::feature::SensorFeature').new.jinit_SensorFeature_1('Roll');
        self;
    }
    method getInstance_0() {
        $jci_SensorFeatureFactory or org::allbinary::game::configuration::feature::SensorFeatureFactory.jclinit;
        return $jsf_SensorFeatureFactory__instance;
    }
    method jinit_SensorFeatureFactory_0() {
        self.jinit_Object_0();
        self.initFields_SensorFeatureFactory();
        self;
    }
}


JR.register('org::allbinary::game::configuration::feature::SensorFeatureFactory', org::allbinary::game::configuration::feature::SensorFeatureFactory);

