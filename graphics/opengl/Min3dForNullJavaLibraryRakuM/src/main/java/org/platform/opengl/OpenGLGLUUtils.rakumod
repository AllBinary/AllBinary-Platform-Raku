# Generated Code Do Not Modify
# package org.platform.opengl
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLGLUUtils;
my $jsf_OpenGLGLUUtils__instance = Any;

class org::platform::opengl::OpenGLGLUUtils is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLGLUUtils or org::platform::opengl::OpenGLGLUUtils.jclinit; }

    method jclinit() {
        return if $jci_OpenGLGLUUtils;
        $jci_OpenGLGLUUtils = True;
        $jsf_OpenGLGLUUtils__instance = JR.c('org::platform::opengl::OpenGLGLUUtils').new.jinit_OpenGLGLUUtils_0();
    }
    method jsget_instance() is rw { $jci_OpenGLGLUUtils or org::platform::opengl::OpenGLGLUUtils.jclinit; $jsf_OpenGLGLUUtils__instance }

    method initFields_OpenGLGLUUtils() {
        self;
    }

    method jinit_OpenGLGLUUtils_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLGLUUtils();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLGLUUtils or org::platform::opengl::OpenGLGLUUtils.jclinit;
        return $jsf_OpenGLGLUUtils__instance;
    }
    method makeByteBuffer_2($bmp is copy, $flip is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    multi method texImage2D_8($gl is copy where { !.defined || JR.instanceOf($_, JR.c('javax::microedition::khronos::opengles::GL10')) }, $glVersion is copy where { !.defined || $_ ~~ Str }, Int $target is copy, Int $level is copy, Bool $generateMipMap is copy, $openGLESImage is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::image::opengles::OpenGLESImage')) }, Int $border is copy, Bool $flip is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    multi method texImage2D_8($gl is copy where { !.defined || JR.instanceOf($_, JR.c('javax::microedition::khronos::opengles::GL10')) }, $glVersion is copy where { !.defined || $_ ~~ Str }, Int $target is copy, Int $level is copy, Bool $generateMipMap is copy, $bitmap is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::graphics::OpenGLBitmap')) }, Int $border is copy, Bool $flip is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::platform::opengl::OpenGLGLUUtils', org::platform::opengl::OpenGLGLUUtils);

