# Generated Code Do Not Modify
# package org.allbinary.graphics.threed
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
need org::allbinary::graphics::threed::GLHolder;
my $jci_SWTJOGLProcessor;
my $jsf_SWTJOGLProcessor__instance = Any;
my $jci_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1;

class org::allbinary::graphics::threed::SWTJOGLProcessor is java::lang::Object does java::lang::Runnable {
    has $.jf_glHolder is rw = Any;

    submethod TWEAK() { $jci_SWTJOGLProcessor or org::allbinary::graphics::threed::SWTJOGLProcessor.jclinit; }

    method jclinit() {
        return if $jci_SWTJOGLProcessor;
        $jci_SWTJOGLProcessor = True;
        $jsf_SWTJOGLProcessor__instance = JR.c('org::allbinary::graphics::threed::SWTJOGLProcessor').new.jinit_SWTJOGLProcessor_0();
    }
    method jsget_instance() is rw { $jci_SWTJOGLProcessor or org::allbinary::graphics::threed::SWTJOGLProcessor.jclinit; $jsf_SWTJOGLProcessor__instance }

    method initFields_SWTJOGLProcessor() {
        $!jf_glHolder = JR.c('org::allbinary::graphics::threed::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1').new.jinit_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1_0();
        self;
    }

    method jinit_SWTJOGLProcessor_0() {
        self.jinit_Object_0();
        self.initFields_SWTJOGLProcessor();
        self;
    }
    method getInstance_0() {
        $jci_SWTJOGLProcessor or org::allbinary::graphics::threed::SWTJOGLProcessor.jclinit;
        return $jsf_SWTJOGLProcessor__instance;
    }
    method init_2($display is copy, $comp is copy) {
    }
    method isHolderCreated_0() {
        return $!jf_glHolder.jf_isCreated;
    }
    method setRenderer_1($renderer is copy) {
    }
    method isJOGL_0() {
        return False;
    }
    method createSurface_0() {
    }
    method onSurfaceCreated_0() {
    }
    method onSurfaceChangedForEvent_1($event is copy) {
    }
    method onSurfaceChanged_0() {
    }
    method onSurfaceChangedWH_2($width is copy, $height is copy) {
    }
    method addListener_0() {
    }
    method addListeners_1($midlet is copy) {
    }
    method run_0() {
    }
    method clear_0() {
    }
    method setCustom_3($width is copy, $height is copy, $ratio is copy) {
    }
    method setRatioProcessor_1($ratioProcessor is copy) {
    }
    method charWidth_2($font is copy, $ch is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method charsWidth_4($font is copy, $ch is copy, $offset is copy, $length is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method stringWidth_2($font is copy, $str is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method substringWidth_4($font is copy, $str is copy, $offset is copy, $len is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}

class org::allbinary::graphics::threed::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 is org::allbinary::graphics::threed::GLHolder {

    submethod TWEAK() { $jci_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 or org::allbinary::graphics::threed::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1.jclinit; }

    method jclinit() {
        return if $jci_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1;
        $jci_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1 = True;
        org::allbinary::graphics::threed::GLHolder.jclinit;
    }

    method initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1() {
        self;
    }
        method jinit_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1_0() {
            self.jinit_GLHolder_0();
            self.initFields_SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1();
            self;
        }
        multi method run_1($renderer is copy) {
        }
}


JR.register('org::allbinary::graphics::threed::SWTJOGLProcessor', org::allbinary::graphics::threed::SWTJOGLProcessor);
JR.register('org::allbinary::graphics::threed::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1', org::allbinary::graphics::threed::SWTJOGLProcessor_SWTJOGLProcessor_Anon_glHolder_1);

