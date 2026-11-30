# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_Features;
my $jsf_Features__SINGLETON = Any;

class org::allbinary::game::configuration::feature::Features is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_list is rw = Any;
    has $.jf_defaultList is rw = Any;

    submethod TWEAK() { $jci_Features or org::allbinary::game::configuration::feature::Features.jclinit; }

    method jclinit() {
        return if $jci_Features;
        $jci_Features = True;
        $jsf_Features__SINGLETON = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_SINGLETON() is rw { $jci_Features or org::allbinary::game::configuration::feature::Features.jclinit; $jsf_Features__SINGLETON }

    method initFields_Features() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_Features or org::allbinary::game::configuration::feature::Features.jclinit;
        if ((JR.same($jsf_Features__SINGLETON, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_Features__SINGLETON = JR.c('org::allbinary::game::configuration::feature::Features').new.jinit_Features_0();
        }
        return $jsf_Features__SINGLETON;
    }
    method jinit_Features_0() {
        self.jinit_Object_0();
        self.initFields_Features();
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_defaultList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self.init_0();
        self;
    }
    method addDefault_1($gameFeature is copy) {
        self.add_1($gameFeature);
        if ((!$!jf_defaultList.contains_1($gameFeature))) {
            $!jf_defaultList.add_1($gameFeature);
        }
    }
    method add_1($gameFeature is copy) {
        if ((!$!jf_list.contains_1($gameFeature))) {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1($gameFeature.toString_0()).toString_0(), self, $!jf_commonStrings.jf_ADD);
            $!jf_list.add_1($gameFeature);
            JR.c('org::allbinary::game::configuration::event::GameFeatureEventHandler').getInstance_0().fireEvent_1(JR.c('org::allbinary::game::configuration::event::GameFeatureEvent').new.jinit_GameFeatureEvent_2($gameFeature, $gameFeature.toString_0()));
        }
    }
    method removeDefault_1($gameFeature is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START_LABEL).append_1($gameFeature.toString_0()).toString_0(), self, 'removeDefault');
        self.remove_1($gameFeature);
        $!jf_defaultList.remove_1($gameFeature);
    }
    method remove_1($gameFeature is copy) {
        if ($!jf_list.contains_1($gameFeature)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_REMOVE);
            $!jf_list.remove_1($gameFeature);
            JR.c('org::allbinary::game::configuration::event::GameFeatureEventHandler').getInstance_0().fireEvent_1(JR.c('org::allbinary::game::configuration::event::GameFeatureEvent').new.jinit_GameFeatureEvent_2($gameFeature, $gameFeature.toString_0()));
        }
    }
    method init_0() {
        {
            my $gameFeatureFactory = JR.c('org::allbinary::game::configuration::feature::GameFeatureFactory').getInstance_0();
            my $inputFeatureFactory = JR.c('org::allbinary::game::configuration::feature::InputFeatureFactory').getInstance_0();
            my $sensorFeatureFactory = JR.c('org::allbinary::game::configuration::feature::SensorFeatureFactory').getInstance_0();
            my $touchFeatureFactory = JR.c('org::allbinary::game::configuration::feature::TouchFeatureFactory').getInstance_0();
            self.addDefault_1($gameFeatureFactory.jf_ARTIFICIAL_INTELLEGENCE_PROCESSOR);
            self.addDefault_1($gameFeatureFactory.jf_COLLIDABLE_INTERFACE_LAYER_PROCESSOR);
            self.addDefault_1($gameFeatureFactory.jf_GAME_INPUT_LAYER_PROCESSOR);
            self.addDefault_1($gameFeatureFactory.jf_TICKABLE_LAYER_PROCESSOR);
            self.addDefault_1($inputFeatureFactory.jf_MULTI_KEY_PRESS);
            self.addDefault_1($inputFeatureFactory.jf_REMOVE_DUPLICATE_KEY_PRESSES);
            self.addDefault_1($gameFeatureFactory.jf_SCREEN_SHAKE);
            self.addDefault_1($gameFeatureFactory.jf_POST_IMAGE_LOADING_MODIFICATION);
            my $operatingSystemInterface = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
            if ($operatingSystemInterface.isOverScan_0()) {
                self.addDefault_1($sensorFeatureFactory.jf_NO_ORIENTATION);
                self.addDefault_1($touchFeatureFactory.jf_HIDE_SCREEN_BUTTONS);
            } else {
                self.addDefault_1($sensorFeatureFactory.jf_ORIENTATION_SENSORS);
                self.addDefault_1($touchFeatureFactory.jf_AUTO_HIDE_SHOW_SCREEN_BUTTONS);
            }
            self.addDefault_1($touchFeatureFactory.jf_TOUCH_ENABLED);
            self.addDefault_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_FULL_SCREEN);
            self.addDefault_1(JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').getInstance_0().jf_LOAD_ONDEMAND);
            CATCH { default {
                my $jcaughtN71021 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71021, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71021;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN71021);
                }
            } }
        }
    }
    method isDefault_1($gameFeature is copy) {
        return $!jf_defaultList.contains_1($gameFeature);
    }
    method isFeature_1($gameFeature is copy) {
        return $!jf_list.contains_1($gameFeature);
    }
    method toggle_1($gameFeature is copy) {
        if (self.isFeature_1($gameFeature)) {
            self.remove_1($gameFeature);
        } else {
            self.add_1($gameFeature);
        }
    }
}


JR.register('org::allbinary::game::configuration::feature::Features', org::allbinary::game::configuration::feature::Features);

