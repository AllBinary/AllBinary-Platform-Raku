# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
use v6.d;
need JR;
need java::lang::Object;
my $jci_ModelViewProjection;
my $jsf_ModelViewProjection__instance = Any;

class org::allbinary::graphics::opengles::shader::ModelViewProjection is java::lang::Object {

    submethod TWEAK() { $jci_ModelViewProjection or org::allbinary::graphics::opengles::shader::ModelViewProjection.jclinit; }

    method jclinit() {
        return if $jci_ModelViewProjection;
        $jci_ModelViewProjection = True;
        $jsf_ModelViewProjection__instance = JR.c('org::allbinary::graphics::opengles::shader::ModelViewProjection').new.jinit_ModelViewProjection_0();
    }
    method jsget_instance() is rw { $jci_ModelViewProjection or org::allbinary::graphics::opengles::shader::ModelViewProjection.jclinit; $jsf_ModelViewProjection__instance }

    method initFields_ModelViewProjection() {
        self;
    }

    method jinit_ModelViewProjection_0() {
        self.jinit_Object_0();
        self.initFields_ModelViewProjection();
        self;
    }
    method getInstance_0() {
        $jci_ModelViewProjection or org::allbinary::graphics::opengles::shader::ModelViewProjection.jclinit;
        return $jsf_ModelViewProjection__instance;
    }
    method get_0() {
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_FLOAT_ARRAY;
    }
}


JR.register('org::allbinary::graphics::opengles::shader::ModelViewProjection', org::allbinary::graphics::opengles::shader::ModelViewProjection);

