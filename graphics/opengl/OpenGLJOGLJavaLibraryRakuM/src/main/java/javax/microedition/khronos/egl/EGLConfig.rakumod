# Generated Code Do Not Modify
# package javax.microedition.khronos.egl
use v6.d;
need JR;
need java::lang::Object;
my $jci_EGLConfig;

class javax::microedition::khronos::egl::EGLConfig is java::lang::Object {

    submethod TWEAK() { $jci_EGLConfig or javax::microedition::khronos::egl::EGLConfig.jclinit; }

    method jclinit() {
        return if $jci_EGLConfig;
        $jci_EGLConfig = True;
    }

    method initFields_EGLConfig() {
        self;
    }
    method jinit_EGLConfig_0() {
        self.jinit_Object_0();
        self.initFields_EGLConfig();
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
        self;
    }
}


JR.register('javax::microedition::khronos::egl::EGLConfig', javax::microedition::khronos::egl::EGLConfig);

