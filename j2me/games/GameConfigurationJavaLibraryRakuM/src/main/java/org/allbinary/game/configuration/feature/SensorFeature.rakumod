# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::feature::Feature;
my $jci_SensorFeature;

class org::allbinary::game::configuration::feature::SensorFeature is org::allbinary::game::configuration::feature::Feature {

    submethod TWEAK() { $jci_SensorFeature or org::allbinary::game::configuration::feature::SensorFeature.jclinit; }

    method jclinit() {
        return if $jci_SensorFeature;
        $jci_SensorFeature = True;
        org::allbinary::game::configuration::feature::Feature.jclinit;
    }

    method initFields_SensorFeature() {
        self;
    }
    method jinit_SensorFeature_1($name is copy) {
        self.jinit_Feature_1($name);
        self.initFields_SensorFeature();
        self;
    }
}


JR.register('org::allbinary::game::configuration::feature::SensorFeature', org::allbinary::game::configuration::feature::SensorFeature);

