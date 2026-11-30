# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLLogUtil;
my $jsf_OpenGLLogUtil__instance = Any;

class org::allbinary::graphics::opengles::OpenGLLogUtil is java::lang::Object {
    has $.jf_MAX_TEXTURE is rw = Any;
    has $.jf_LOG_ERROR is rw = Any;
    has $.jf_IMAGE is rw = Any;

    submethod TWEAK() { $jci_OpenGLLogUtil or org::allbinary::graphics::opengles::OpenGLLogUtil.jclinit; }

    method jclinit() {
        return if $jci_OpenGLLogUtil;
        $jci_OpenGLLogUtil = True;
        $jsf_OpenGLLogUtil__instance = JR.c('org::allbinary::graphics::opengles::OpenGLLogUtil').new.jinit_OpenGLLogUtil_0();
    }
    method jsget_instance() is rw { $jci_OpenGLLogUtil or org::allbinary::graphics::opengles::OpenGLLogUtil.jclinit; $jsf_OpenGLLogUtil__instance }

    method initFields_OpenGLLogUtil() {
        $!jf_MAX_TEXTURE = ' Max Texture Size: ';
        $!jf_LOG_ERROR = 'logError';
        $!jf_IMAGE = ' Image: ';
        self;
    }

    method jinit_OpenGLLogUtil_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLLogUtil();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLLogUtil or org::allbinary::graphics::opengles::OpenGLLogUtil.jclinit;
        return $jsf_OpenGLLogUtil__instance;
    }
    method logError_1($gl is copy) {
        my $error = $gl.glGetError_0();
        if (($error != JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_NO_ERROR)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::image::opengles::OpenGLStrings').getInstance_0().jf_GL_ERROR_LABEL);
            $stringBuffer.appendint_1($error);
            if (($error == 1281)) {
                $stringBuffer.append_1($!jf_MAX_TEXTURE);
                my $maxTextureSize = JR.newArray(1, 0);
                $gl.glGetIntegerv_3(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_MAX_TEXTURE_SIZE, $maxTextureSize, 0);
                $stringBuffer.appendint_1($maxTextureSize[0]);
            }
            if (($error == 1280)) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringBuffer.toString_0(), self, JR.c('org::allbinary::image::opengles::OpenGLStrings').getInstance_0().jf_SET);
            } else {
                JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2($stringBuffer.toString_0(), self);
            }
        }
    }
    method logError_2($gl is copy, $image is copy) {
        my $error = $gl.glGetError_0();
        if (($error != JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_NO_ERROR)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(JR.c('org::allbinary::image::opengles::OpenGLStrings').getInstance_0().jf_GL_ERROR_LABEL);
            $stringBuffer.appendint_1($error);
            if (($error == 1281)) {
                $stringBuffer.append_1($!jf_MAX_TEXTURE);
                my $maxTextureSize = JR.newArray(1, 0);
                $gl.glGetIntegerv_3(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_MAX_TEXTURE_SIZE, $maxTextureSize, 0);
                $stringBuffer.appendint_1($maxTextureSize[0]);
            }
            $stringBuffer.append_1($!jf_IMAGE);
            $stringBuffer.append_1($image.toString_0());
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3($stringBuffer.toString_0(), self, $!jf_LOG_ERROR);
        }
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLLogUtil', org::allbinary::graphics::opengles::OpenGLLogUtil);

