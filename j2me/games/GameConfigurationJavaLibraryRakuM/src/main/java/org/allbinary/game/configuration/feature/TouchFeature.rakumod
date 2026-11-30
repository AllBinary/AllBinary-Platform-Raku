# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::feature::Feature;
my $jci_TouchFeature;

class org::allbinary::game::configuration::feature::TouchFeature is org::allbinary::game::configuration::feature::Feature {

    submethod TWEAK() { $jci_TouchFeature or org::allbinary::game::configuration::feature::TouchFeature.jclinit; }

    method jclinit() {
        return if $jci_TouchFeature;
        $jci_TouchFeature = True;
        org::allbinary::game::configuration::feature::Feature.jclinit;
    }

    method initFields_TouchFeature() {
        self;
    }
    method jinit_TouchFeature_1($name is copy) {
        self.jinit_Feature_1($name);
        self.initFields_TouchFeature();
        self;
    }
}


JR.register('org::allbinary::game::configuration::feature::TouchFeature', org::allbinary::game::configuration::feature::TouchFeature);

