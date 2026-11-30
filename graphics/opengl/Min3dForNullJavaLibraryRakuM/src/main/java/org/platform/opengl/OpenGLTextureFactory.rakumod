# Generated Code Do Not Modify
# package org.platform.opengl
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::platform::opengles::PlatformTextureBaseFactory;
my $jci_OpenGLTextureFactory;
my $jsf_OpenGLTextureFactory__instance = Any;

class org::platform::opengl::OpenGLTextureFactory is org::allbinary::platform::opengles::PlatformTextureBaseFactory {
    has $.jf_gluUtils is rw = Any;

    submethod TWEAK() { $jci_OpenGLTextureFactory or org::platform::opengl::OpenGLTextureFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLTextureFactory;
        $jci_OpenGLTextureFactory = True;
        org::allbinary::platform::opengles::PlatformTextureBaseFactory.jclinit;
        $jsf_OpenGLTextureFactory__instance = JR.c('org::platform::opengl::OpenGLTextureFactory').new.jinit_OpenGLTextureFactory_0();
    }
    method jsget_instance() is rw { $jci_OpenGLTextureFactory or org::platform::opengl::OpenGLTextureFactory.jclinit; $jsf_OpenGLTextureFactory__instance }

    method initFields_OpenGLTextureFactory() {
        $!jf_gluUtils = JR.c('org::platform::opengl::OpenGLGLUUtils').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLTextureFactory or org::platform::opengl::OpenGLTextureFactory.jclinit;
        return $jsf_OpenGLTextureFactory__instance;
    }
    method jinit_OpenGLTextureFactory_0() {
        self.jinit_PlatformTextureBaseFactory_0();
        self.initFields_OpenGLTextureFactory();
        self;
    }
    method load_6($gl is copy, $target is copy, $level is copy, $image is copy, $border is copy, $flip is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::platform::opengl::OpenGLTextureFactory', org::platform::opengl::OpenGLTextureFactory);

