# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::shader::CompositeShaderUpdater;
my $jci_SimpleCompositeShaderUpdater;

class org::allbinary::graphics::opengles::shader::SimpleCompositeShaderUpdater is org::allbinary::graphics::opengles::shader::CompositeShaderUpdater {

    submethod TWEAK() { $jci_SimpleCompositeShaderUpdater or org::allbinary::graphics::opengles::shader::SimpleCompositeShaderUpdater.jclinit; }

    method jclinit() {
        return if $jci_SimpleCompositeShaderUpdater;
        $jci_SimpleCompositeShaderUpdater = True;
        org::allbinary::graphics::opengles::shader::CompositeShaderUpdater.jclinit;
    }

    method initFields_SimpleCompositeShaderUpdater() {
        self;
    }
    method jinit_SimpleCompositeShaderUpdater_4($uniformBlockArray is copy, $uniformArray is copy, $attributeArray is copy, $attributeHandleArray is copy) {
        self.jinit_CompositeShaderUpdater_4($uniformBlockArray, $uniformArray, $attributeArray, $attributeHandleArray);
        self.initFields_SimpleCompositeShaderUpdater();
        self;
    }
}


JR.register('org::allbinary::graphics::opengles::shader::SimpleCompositeShaderUpdater', org::allbinary::graphics::opengles::shader::SimpleCompositeShaderUpdater);

