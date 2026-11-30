# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::init::Init;
my $jci_InGameFeatures;

class org::allbinary::game::configuration::InGameFeatures is org::allbinary::init::Init {

    submethod TWEAK() { $jci_InGameFeatures or org::allbinary::game::configuration::InGameFeatures.jclinit; }

    method jclinit() {
        return if $jci_InGameFeatures;
        $jci_InGameFeatures = True;
        org::allbinary::init::Init.jclinit;
    }

    method initFields_InGameFeatures() {
        self;
    }

    method jinit_InGameFeatures_0() {
        self.jinit_Init_0();
        self.initFields_InGameFeatures();
        self;
    }
    method init_0() {
        my $LABEL = 'Screen Buttons';
        my $orientationData = JR.c('org::allbinary::input::gyro::OrientationData').getInstance_0();
        my $exclusiveOrientationSensorVector = JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').getExclusiveInstance_0().get_0().get_1($orientationData.jf_ORIENTATION_SENSOR_INPUT);
        my $inGameFeatureChoiceGroups = JR.c('org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups').getExclusiveInstance_0();
        if ((($exclusiveOrientationSensorVector).defined)) {
            my $inGameExclusiveOrientationSensorVectorCanBeNull = $inGameFeatureChoiceGroups.get_0().get_1($orientationData.jf_ORIENTATION_SENSOR_INPUT);
            if ((!($inGameExclusiveOrientationSensorVectorCanBeNull).defined)) {
                self.addToInGameMenu_0();
            } else {
                my $inGameExclusiveOrientationSensorVector = $inGameExclusiveOrientationSensorVectorCanBeNull;
                if (($inGameExclusiveOrientationSensorVector.size_0() == 0)) {
                    self.addToInGameMenu_0();
                }
            }
        }
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        if ((($features.isFeature_1(JR.c('org::allbinary::game::configuration::feature::TouchFeatureFactory').getInstance_0().jf_SHOW_SCREEN_BUTTONS) || $features.isFeature_1(JR.c('org::allbinary::game::configuration::feature::TouchFeatureFactory').getInstance_0().jf_AUTO_HIDE_SHOW_SCREEN_BUTTONS)) || $features.isFeature_1(JR.c('org::allbinary::game::configuration::feature::TouchFeatureFactory').getInstance_0().jf_HIDE_SCREEN_BUTTONS))) {
            my $exclusiveScreenButtonsVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $touchFeatureFactory = JR.c('org::allbinary::game::configuration::feature::TouchFeatureFactory').getInstance_0();
            $exclusiveScreenButtonsVector.add_1($touchFeatureFactory.jf_AUTO_HIDE_SHOW_SCREEN_BUTTONS);
            $exclusiveScreenButtonsVector.add_1($touchFeatureFactory.jf_SHOW_SCREEN_BUTTONS);
            $exclusiveScreenButtonsVector.add_1($touchFeatureFactory.jf_HIDE_SCREEN_BUTTONS);
            $inGameFeatureChoiceGroups.add_2($LABEL, $exclusiveScreenButtonsVector);
        }
    }
    method addToInGameMenu_0() {
        my $orientationData = JR.c('org::allbinary::input::gyro::OrientationData').getInstance_0();
        my $inGameExclusiveOrientationSensorVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $inGameExclusiveOrientationSensorVector.add_1(JR.c('org::allbinary::game::configuration::feature::SensorFeatureFactory').getInstance_0().jf_ORIENTATION_SENSORS);
        $inGameExclusiveOrientationSensorVector.add_1(JR.c('org::allbinary::game::configuration::feature::SensorFeatureFactory').getInstance_0().jf_NO_ORIENTATION);
        JR.c('org::allbinary::game::configuration::feature::InGameFeatureChoiceGroups').getExclusiveInstance_0().add_2($orientationData.jf_ORIENTATION_SENSOR_INPUT, $inGameExclusiveOrientationSensorVector);
    }
    method isAny_0() {
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $touchFeatureFactory = JR.c('org::allbinary::game::configuration::feature::TouchFeatureFactory').getInstance_0();
        if ((($features.isFeature_1($touchFeatureFactory.jf_SHOW_SCREEN_BUTTONS) || $features.isFeature_1($touchFeatureFactory.jf_AUTO_HIDE_SHOW_SCREEN_BUTTONS)) || $features.isFeature_1($touchFeatureFactory.jf_HIDE_SCREEN_BUTTONS))) {
            return True;
        }
        my $exclusiveOrientationSensorVector = JR.c('org::allbinary::game::configuration::feature::GameFeatureChoiceGroups').getExclusiveInstance_0().get_0().get_1(JR.c('org::allbinary::input::gyro::OrientationData').getInstance_0().jf_ORIENTATION_SENSOR_INPUT);
        if ((($exclusiveOrientationSensorVector).defined)) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::game::configuration::InGameFeatures', org::allbinary::game::configuration::InGameFeatures);

