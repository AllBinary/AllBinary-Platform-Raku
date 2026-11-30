# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::configuration::feature::Feature;
my $jci_OpenGLFeature;

class org::allbinary::graphics::opengles::OpenGLFeature is org::allbinary::game::configuration::feature::Feature {

    submethod TWEAK() { $jci_OpenGLFeature or org::allbinary::graphics::opengles::OpenGLFeature.jclinit; }

    method jclinit() {
        return if $jci_OpenGLFeature;
        $jci_OpenGLFeature = True;
        org::allbinary::game::configuration::feature::Feature.jclinit;
    }

    method initFields_OpenGLFeature() {
        self;
    }
    method jinit_OpenGLFeature_1($name is copy) {
        self.jinit_Feature_1($name);
        self.initFields_OpenGLFeature();
        self;
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLFeature', org::allbinary::graphics::opengles::OpenGLFeature);

