# Generated Code Do Not Modify
# package org.allbinary.device
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLESNullGraphicsFactory;
my $jsf_OpenGLESNullGraphicsFactory__instance = Any;

class org::allbinary::device::OpenGLESNullGraphicsFactory is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLESNullGraphicsFactory or org::allbinary::device::OpenGLESNullGraphicsFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESNullGraphicsFactory;
        $jci_OpenGLESNullGraphicsFactory = True;
        $jsf_OpenGLESNullGraphicsFactory__instance = JR.c('org::allbinary::device::OpenGLESGraphics').new.jinit_OpenGLESGraphics_0();
    }
    method jsget_instance() is rw { $jci_OpenGLESNullGraphicsFactory or org::allbinary::device::OpenGLESNullGraphicsFactory.jclinit; $jsf_OpenGLESNullGraphicsFactory__instance }

    method initFields_OpenGLESNullGraphicsFactory() {
        self;
    }

    method jinit_OpenGLESNullGraphicsFactory_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLESNullGraphicsFactory();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLESNullGraphicsFactory or org::allbinary::device::OpenGLESNullGraphicsFactory.jclinit;
        return $jsf_OpenGLESNullGraphicsFactory__instance;
    }
}


JR.register('org::allbinary::device::OpenGLESNullGraphicsFactory', org::allbinary::device::OpenGLESNullGraphicsFactory);

