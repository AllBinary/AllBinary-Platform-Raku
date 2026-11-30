# Generated Code Do Not Modify
# package org.platform
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLResources;
my $jsf_OpenGLResources__instance = Any;

class org::platform::OpenGLResources is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLResources or org::platform::OpenGLResources.jclinit; }

    method jclinit() {
        return if $jci_OpenGLResources;
        $jci_OpenGLResources = True;
        $jsf_OpenGLResources__instance = JR.c('org::platform::OpenGLResources').new.jinit_OpenGLResources_0();
    }
    method jsget_instance() is rw { $jci_OpenGLResources or org::platform::OpenGLResources.jclinit; $jsf_OpenGLResources__instance }

    method initFields_OpenGLResources() {
        self;
    }

    method jinit_OpenGLResources_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLResources();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLResources or org::platform::OpenGLResources.jclinit;
        return $jsf_OpenGLResources__instance;
    }
    method init_0() {
    }
    method isExcluded_1($name is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getIdentifier_3($name is copy, $defType is copy, $defPackage is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method openRawResource_1($id is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method openRawResourceFromName_1($resourceName is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getResourceAsStream_1($resourceName is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getPackageName_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::platform::OpenGLResources', org::platform::OpenGLResources);

