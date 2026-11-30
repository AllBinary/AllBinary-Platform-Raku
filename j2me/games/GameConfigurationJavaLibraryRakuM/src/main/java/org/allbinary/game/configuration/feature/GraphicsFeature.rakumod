# Generated Code Do Not Modify
# package org.allbinary.game.configuration.feature
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::feature::Feature;
my $jci_GraphicsFeature;

class org::allbinary::game::configuration::feature::GraphicsFeature is org::allbinary::game::configuration::feature::Feature {

    submethod TWEAK() { $jci_GraphicsFeature or org::allbinary::game::configuration::feature::GraphicsFeature.jclinit; }

    method jclinit() {
        return if $jci_GraphicsFeature;
        $jci_GraphicsFeature = True;
        org::allbinary::game::configuration::feature::Feature.jclinit;
    }

    method initFields_GraphicsFeature() {
        self;
    }
    method jinit_GraphicsFeature_1($name is copy) {
        self.jinit_Feature_1($name);
        self.initFields_GraphicsFeature();
        self;
    }
}


JR.register('org::allbinary::game::configuration::feature::GraphicsFeature', org::allbinary::game::configuration::feature::GraphicsFeature);

