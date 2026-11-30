# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
my $jci_MultiPlayerGameFeatureFactory;
my $jsf_MultiPlayerGameFeatureFactory__instance = Any;

class org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory is java::lang::Object {

    submethod TWEAK() { $jci_MultiPlayerGameFeatureFactory or org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory.jclinit; }

    method jclinit() {
        return if $jci_MultiPlayerGameFeatureFactory;
        $jci_MultiPlayerGameFeatureFactory = True;
        $jsf_MultiPlayerGameFeatureFactory__instance = JR.c('org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory').new.jinit_MultiPlayerGameFeatureFactory_0();
    }
    method jsget_instance() is rw { $jci_MultiPlayerGameFeatureFactory or org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory.jclinit; $jsf_MultiPlayerGameFeatureFactory__instance }

    method initFields_MultiPlayerGameFeatureFactory() {
        self;
    }
    method getInstance_0() {
        $jci_MultiPlayerGameFeatureFactory or org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory.jclinit;
        return $jsf_MultiPlayerGameFeatureFactory__instance;
    }
    method jinit_MultiPlayerGameFeatureFactory_0() {
        self.jinit_Object_0();
        self.initFields_MultiPlayerGameFeatureFactory();
        self;
    }
    method addCommands_1($anyType is copy) {
    }
}


JR.register('org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory', org::allbinary::game::configuration::feature::MultiPlayerGameFeatureFactory);

