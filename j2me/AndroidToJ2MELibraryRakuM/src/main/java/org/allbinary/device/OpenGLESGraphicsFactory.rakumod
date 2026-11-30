# Generated Code Do Not Modify
# package org.allbinary.device
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLESGraphicsFactory;

class org::allbinary::device::OpenGLESGraphicsFactory is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLESGraphicsFactory or org::allbinary::device::OpenGLESGraphicsFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESGraphicsFactory;
        $jci_OpenGLESGraphicsFactory = True;
    }

    method initFields_OpenGLESGraphicsFactory() {
        self;
    }

    method jinit_OpenGLESGraphicsFactory_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLESGraphicsFactory();
        self;
    }
    method getOpenGLESGraphicsInstance_0() {
        return JR.c('org::allbinary::device::OpenGLESNullGraphicsFactory').getInstance_0();
    }
}


JR.register('org::allbinary::device::OpenGLESGraphicsFactory', org::allbinary::device::OpenGLESGraphicsFactory);

