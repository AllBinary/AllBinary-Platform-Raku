# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_NullOpenGLProcessorFactory;
my $jsf_NullOpenGLProcessorFactory__instance = Any;

class org::allbinary::graphics::opengles::NullOpenGLProcessorFactory is java::lang::Object {

    submethod TWEAK() { $jci_NullOpenGLProcessorFactory or org::allbinary::graphics::opengles::NullOpenGLProcessorFactory.jclinit; }

    method jclinit() {
        return if $jci_NullOpenGLProcessorFactory;
        $jci_NullOpenGLProcessorFactory = True;
        $jsf_NullOpenGLProcessorFactory__instance = JR.c('org::allbinary::graphics::opengles::OpenGLProcessor').new.jinit_OpenGLProcessor_0();
    }
    method jsget_instance() is rw { $jci_NullOpenGLProcessorFactory or org::allbinary::graphics::opengles::NullOpenGLProcessorFactory.jclinit; $jsf_NullOpenGLProcessorFactory__instance }

    method initFields_NullOpenGLProcessorFactory() {
        self;
    }

    method jinit_NullOpenGLProcessorFactory_0() {
        self.jinit_Object_0();
        self.initFields_NullOpenGLProcessorFactory();
        self;
    }
    method getInstance_0() {
        $jci_NullOpenGLProcessorFactory or org::allbinary::graphics::opengles::NullOpenGLProcessorFactory.jclinit;
        return $jsf_NullOpenGLProcessorFactory__instance;
    }
}


JR.register('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory', org::allbinary::graphics::opengles::NullOpenGLProcessorFactory);

