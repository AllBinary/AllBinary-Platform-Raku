# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchFeatureFactory;
my $jsf_TouchFeatureFactory__instance = Any;

class org::allbinary::game::configuration::feature::TouchFeatureFactory is java::lang::Object {
    has $.jf_TOUCH_ENABLED is rw = Any;
    has $.jf_SHOW_SCREEN_BUTTONS is rw = Any;
    has $.jf_AUTO_HIDE_SHOW_SCREEN_BUTTONS is rw = Any;
    has $.jf_HIDE_SCREEN_BUTTONS is rw = Any;

    submethod TWEAK() { $jci_TouchFeatureFactory or org::allbinary::game::configuration::feature::TouchFeatureFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchFeatureFactory;
        $jci_TouchFeatureFactory = True;
        $jsf_TouchFeatureFactory__instance = JR.c('org::allbinary::game::configuration::feature::TouchFeatureFactory').new.jinit_TouchFeatureFactory_0();
    }
    method jsget_instance() is rw { $jci_TouchFeatureFactory or org::allbinary::game::configuration::feature::TouchFeatureFactory.jclinit; $jsf_TouchFeatureFactory__instance }

    method initFields_TouchFeatureFactory() {
        $!jf_TOUCH_ENABLED = JR.c('org::allbinary::game::configuration::feature::TouchFeature').new.jinit_TouchFeature_1('Touch Enabled');
        $!jf_SHOW_SCREEN_BUTTONS = JR.c('org::allbinary::game::configuration::feature::TouchFeature').new.jinit_TouchFeature_1('Show');
        $!jf_AUTO_HIDE_SHOW_SCREEN_BUTTONS = JR.c('org::allbinary::game::configuration::feature::TouchFeature').new.jinit_TouchFeature_1('Auto Hide (One Level)');
        $!jf_HIDE_SCREEN_BUTTONS = JR.c('org::allbinary::game::configuration::feature::TouchFeature').new.jinit_TouchFeature_1('Hide');
        self;
    }
    method getInstance_0() {
        $jci_TouchFeatureFactory or org::allbinary::game::configuration::feature::TouchFeatureFactory.jclinit;
        return $jsf_TouchFeatureFactory__instance;
    }
    method jinit_TouchFeatureFactory_0() {
        self.jinit_Object_0();
        self.initFields_TouchFeatureFactory();
        self;
    }
}


JR.register('org::allbinary::game::configuration::feature::TouchFeatureFactory', org::allbinary::game::configuration::feature::TouchFeatureFactory);

