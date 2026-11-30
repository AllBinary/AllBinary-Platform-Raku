# Generated Code Do Not Modify
# package org.allbinary.device
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLESGraphicsCompositeFactory;
my $jsf_OpenGLESGraphicsCompositeFactory__instance = Any;

class org::allbinary::device::OpenGLESGraphicsCompositeFactory is java::lang::Object {
    has $.jf_openGLESGraphicsFactory is rw = Any;

    submethod TWEAK() { $jci_OpenGLESGraphicsCompositeFactory or org::allbinary::device::OpenGLESGraphicsCompositeFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESGraphicsCompositeFactory;
        $jci_OpenGLESGraphicsCompositeFactory = True;
        $jsf_OpenGLESGraphicsCompositeFactory__instance = JR.c('org::allbinary::device::OpenGLESGraphicsCompositeFactory').new.jinit_OpenGLESGraphicsCompositeFactory_0();
    }
    method jsget_instance() is rw { $jci_OpenGLESGraphicsCompositeFactory or org::allbinary::device::OpenGLESGraphicsCompositeFactory.jclinit; $jsf_OpenGLESGraphicsCompositeFactory__instance }

    method initFields_OpenGLESGraphicsCompositeFactory() {
        $!jf_openGLESGraphicsFactory = JR.c('org::allbinary::device::OpenGLESGraphicsFactory').new.jinit_OpenGLESGraphicsFactory_0();
        self;
    }

    method jinit_OpenGLESGraphicsCompositeFactory_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLESGraphicsCompositeFactory();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLESGraphicsCompositeFactory or org::allbinary::device::OpenGLESGraphicsCompositeFactory.jclinit;
        return $jsf_OpenGLESGraphicsCompositeFactory__instance;
    }
    method set_1($openGLESGraphicsFactory is copy) {
        $!jf_openGLESGraphicsFactory = $openGLESGraphicsFactory;
    }
    method get_0() {
        return $!jf_openGLESGraphicsFactory;
    }
}


JR.register('org::allbinary::device::OpenGLESGraphicsCompositeFactory', org::allbinary::device::OpenGLESGraphicsCompositeFactory);

