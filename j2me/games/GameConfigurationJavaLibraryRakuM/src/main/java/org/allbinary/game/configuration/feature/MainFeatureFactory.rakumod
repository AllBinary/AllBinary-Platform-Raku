# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_MainFeatureFactory;
my $jsf_MainFeatureFactory__instance = Any;

class org::allbinary::game::configuration::feature::MainFeatureFactory is java::lang::Object {
    has $.jf_FULL_SCREEN is rw = Any;
    has $.jf_TITLE_BAR is rw = Any;
    has $.jf_STATIC is rw = Any;
    has $.jf_LOAD_ONDEMAND is rw = Any;
    has $.jf_LOAD_ALL is rw = Any;

    submethod TWEAK() { $jci_MainFeatureFactory or org::allbinary::game::configuration::feature::MainFeatureFactory.jclinit; }

    method jclinit() {
        return if $jci_MainFeatureFactory;
        $jci_MainFeatureFactory = True;
        $jsf_MainFeatureFactory__instance = JR.c('org::allbinary::game::configuration::feature::MainFeatureFactory').new.jinit_MainFeatureFactory_0();
    }
    method jsget_instance() is rw { $jci_MainFeatureFactory or org::allbinary::game::configuration::feature::MainFeatureFactory.jclinit; $jsf_MainFeatureFactory__instance }

    method initFields_MainFeatureFactory() {
        $!jf_FULL_SCREEN = JR.c('org::allbinary::game::configuration::feature::Feature').new.jinit_Feature_1('Full Screen');
        $!jf_TITLE_BAR = JR.c('org::allbinary::game::configuration::feature::Feature').new.jinit_Feature_1('Title Bar');
        $!jf_STATIC = JR.c('org::allbinary::game::configuration::feature::Feature').new.jinit_Feature_1('Static Dependent Feature');
        $!jf_LOAD_ONDEMAND = JR.c('org::allbinary::game::configuration::feature::Feature').new.jinit_Feature_1('Load OnDemand');
        $!jf_LOAD_ALL = JR.c('org::allbinary::game::configuration::feature::Feature').new.jinit_Feature_1('Load All');
        self;
    }

    method jinit_MainFeatureFactory_0() {
        self.jinit_Object_0();
        self.initFields_MainFeatureFactory();
        self;
    }
    method getInstance_0() {
        $jci_MainFeatureFactory or org::allbinary::game::configuration::feature::MainFeatureFactory.jclinit;
        return $jsf_MainFeatureFactory__instance;
    }
}


JR.register('org::allbinary::game::configuration::feature::MainFeatureFactory', org::allbinary::game::configuration::feature::MainFeatureFactory);

