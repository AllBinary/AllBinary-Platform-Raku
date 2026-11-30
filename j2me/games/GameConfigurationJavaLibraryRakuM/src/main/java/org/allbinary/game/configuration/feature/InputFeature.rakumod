# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::feature::Feature;
my $jci_InputFeature;

class org::allbinary::game::configuration::feature::InputFeature is org::allbinary::game::configuration::feature::Feature {

    submethod TWEAK() { $jci_InputFeature or org::allbinary::game::configuration::feature::InputFeature.jclinit; }

    method jclinit() {
        return if $jci_InputFeature;
        $jci_InputFeature = True;
        org::allbinary::game::configuration::feature::Feature.jclinit;
    }

    method initFields_InputFeature() {
        self;
    }
    method jinit_InputFeature_1($name is copy) {
        self.jinit_Feature_1($name);
        self.initFields_InputFeature();
        self;
    }
}


JR.register('org::allbinary::game::configuration::feature::InputFeature', org::allbinary::game::configuration::feature::InputFeature);

