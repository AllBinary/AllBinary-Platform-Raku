# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::feature::Feature;
my $jci_GameFeature;

class org::allbinary::game::configuration::feature::GameFeature is org::allbinary::game::configuration::feature::Feature {

    submethod TWEAK() { $jci_GameFeature or org::allbinary::game::configuration::feature::GameFeature.jclinit; }

    method jclinit() {
        return if $jci_GameFeature;
        $jci_GameFeature = True;
        org::allbinary::game::configuration::feature::Feature.jclinit;
    }

    method initFields_GameFeature() {
        self;
    }
    method jinit_GameFeature_1($name is copy) {
        self.jinit_Feature_1($name);
        self.initFields_GameFeature();
        self;
    }
}


JR.register('org::allbinary::game::configuration::feature::GameFeature', org::allbinary::game::configuration::feature::GameFeature);

