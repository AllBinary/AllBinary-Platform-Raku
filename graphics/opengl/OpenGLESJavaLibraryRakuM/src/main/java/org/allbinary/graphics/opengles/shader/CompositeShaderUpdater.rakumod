# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::opengles::shader::ShaderUpdater;
my $jci_CompositeShaderUpdater;
my $jsf_CompositeShaderUpdater__instanceC = Any;

class org::allbinary::graphics::opengles::shader::CompositeShaderUpdater is org::allbinary::graphics::opengles::shader::ShaderUpdater {
    has $.jf_commonSeps is rw = Any;
    has $.jf_shaderStrings is rw = Any;
    has $.jf_uniformBlockHandleArray is rw = Any;
    has $.jf_uniformBlockArray is rw = Any;
    has $.jf_uniformHandleArray is rw = Any;
    has $.jf_uniformArray is rw = Any;
    has $.jf_attributeHandleArray is rw = Any;
    has $.jf_attributeArray is rw = Any;

    submethod TWEAK() { $jci_CompositeShaderUpdater or org::allbinary::graphics::opengles::shader::CompositeShaderUpdater.jclinit; }

    method jclinit() {
        return if $jci_CompositeShaderUpdater;
        $jci_CompositeShaderUpdater = True;
        org::allbinary::graphics::opengles::shader::ShaderUpdater.jclinit;
        $jsf_CompositeShaderUpdater__instanceC = JR.c('org::allbinary::graphics::opengles::shader::CompositeShaderUpdater').new.jinit_CompositeShaderUpdater_4(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0(), JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY);
    }
    method jsget_instanceC() is rw { $jci_CompositeShaderUpdater or org::allbinary::graphics::opengles::shader::CompositeShaderUpdater.jclinit; $jsf_CompositeShaderUpdater__instanceC }

    method initFields_CompositeShaderUpdater() {
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_shaderStrings = JR.c('org::allbinary::graphics::opengles::shader::ShaderStrings').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_CompositeShaderUpdater or org::allbinary::graphics::opengles::shader::CompositeShaderUpdater.jclinit;
        return $jsf_CompositeShaderUpdater__instanceC;
    }
    method jinit_CompositeShaderUpdater_4($uniformBlockArray is copy, $uniformArray is copy, $attributeArray is copy, $attributeHandleArray is copy) {
        self.jinit_ShaderUpdater_0();
        self.initFields_CompositeShaderUpdater();
        $!jf_uniformBlockArray = $uniformBlockArray;
        $!jf_uniformBlockHandleArray = JR.newArray($!jf_uniformBlockArray.elems, 0);
        $!jf_uniformArray = $uniformArray;
        $!jf_uniformHandleArray = JR.newArray($!jf_uniformArray.elems, 0);
        $!jf_attributeArray = $attributeArray;
        $!jf_attributeHandleArray = $attributeHandleArray;
        self;
    }
    method onSurfaceCreated_3($gl is copy, $eglConfig is copy, $programHandle is copy) {
    }
    method onSurfaceDestroyed_1($gl is copy) {
    }
}


JR.register('org::allbinary::graphics::opengles::shader::CompositeShaderUpdater', org::allbinary::graphics::opengles::shader::CompositeShaderUpdater);

