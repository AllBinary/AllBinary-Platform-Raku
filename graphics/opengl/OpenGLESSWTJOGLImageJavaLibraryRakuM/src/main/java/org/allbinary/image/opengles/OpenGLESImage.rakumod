# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::lcdui::Image;
need org::allbinary::image::opengles::OpenGLSurfaceChangedInterface;
my $jci_OpenGLESImage;
my $jsf_OpenGLESImage__NULL_OPENGL_IMAGE = Any;
my $jsf_OpenGLESImage__texture2dList = Any;
my $jsf_OpenGLESImage__TYPE = 4;

class org::allbinary::image::opengles::OpenGLESImage is javax::microedition::lcdui::Image does org::allbinary::image::opengles::OpenGLSurfaceChangedInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_textureFactory is rw = Any;
    has $.jf_openGLBitmap is rw = Any;
    has $.jf_imageProcessor is rw = Any;
    has $.jf_openGLESImageTranslate is rw = Any;
    has $.jf_openGLESImageProperties is rw = Any;

    submethod TWEAK() { $jci_OpenGLESImage or org::allbinary::image::opengles::OpenGLESImage.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESImage;
        $jci_OpenGLESImage = True;
        javax::microedition::lcdui::Image.jclinit;
        $jsf_OpenGLESImage__NULL_OPENGL_IMAGE = JR.c('org::allbinary::image::opengles::OpenGLESImage').new.jinit_OpenGLESImage_3(JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE, JR.c('org::allbinary::platform::graphics::PlatformBitmapBaseFactory').jsget_NULL_PLATFORM_BITMAP_BASE_FACTORY, JR.c('org::allbinary::platform::opengles::PlatformTextureBaseFactory').jsget_NULL_PLATFORM_TEXTURE_BASE_FACTORY);
        $jsf_OpenGLESImage__texture2dList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method jsget_NULL_OPENGL_IMAGE() is rw { $jci_OpenGLESImage or org::allbinary::image::opengles::OpenGLESImage.jclinit; $jsf_OpenGLESImage__NULL_OPENGL_IMAGE }
    method jsget_texture2dList() is rw { $jci_OpenGLESImage or org::allbinary::image::opengles::OpenGLESImage.jclinit; $jsf_OpenGLESImage__texture2dList }
    method jsget_TYPE() is rw { $jci_OpenGLESImage or org::allbinary::image::opengles::OpenGLESImage.jclinit; $jsf_OpenGLESImage__TYPE }

    method initFields_OpenGLESImage() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_imageProcessor = JR.c('org::allbinary::image::opengles::OpenGLESImageProcessor').getInstance_0();
        $!jf_openGLESImageTranslate = JR.c('org::allbinary::image::opengles::OpenGLESImageTranslate').getInstance_0();
        $!jf_openGLESImageProperties = JR.c('org::allbinary::image::opengles::OpenGLESImageProperties').new.jinit_OpenGLESImageProperties_0();
        self;
    }
    method jinit_OpenGLESImage_3($image is copy, $bitmapFactory is copy, $textureFactory is copy) {
        self.jinit_Image_2($image.getName_0(), JR.c('javax::microedition::lcdui::PostLoadImageProcessor').jsget_NULL_POST_LOAD_IMAGE_PROCESSOR);
        self.initFields_OpenGLESImage();
        $!jf_openGLBitmap = $bitmapFactory.createBitmap_1($image);
        $!jf_textureFactory = $textureFactory;
        JR.c('org::allbinary::image::opengles::OpenGLImageCacheFactory').getInstance_0().init_1(self);
        self.jf_platformImage = JR.c('javax::microedition::lcdui::OpenGLESPostLoadPlatformImage').getInstance_0();
        self;
    }
    method getHeight_0() {
        return JR.d2i((($!jf_openGLBitmap.getHeight_0() * $!jf_openGLESImageProperties.jf_scaleY2)));
    }
    method getWidth_0() {
        return JR.d2i((($!jf_openGLBitmap.getWidth_0() * $!jf_openGLESImageProperties.jf_scaleX2)));
    }
    method set_1($gl is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method initTexture_1($gl is copy) {
        if ((!$jsf_OpenGLESImage__texture2dList.contains_1(self))) {
            $jsf_OpenGLESImage__texture2dList.add_1(self);
            my $textures = JR.newArray(1, 0);
            $gl.glEnable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
            if (($!jf_openGLESImageProperties.jf_textureID != JR.i32(-1))) {
                $textures[0] = $!jf_openGLESImageProperties.jf_textureID;
                $gl.glDeleteTextures_3(1, $textures, 0);
            }
            $gl.glGenTextures_3(1, $textures, 0);
            $!jf_openGLESImageProperties.jf_textureID = $textures[0];
            $gl.glBindTexture_2(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, $!jf_openGLESImageProperties.jf_textureID);
            $gl.glTexParameterf_3(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_MIN_FILTER, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_NEAREST);
            $gl.glTexParameterf_3(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_WRAP_S, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_CLAMP_TO_EDGE);
            $gl.glTexParameterf_3(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_WRAP_T, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_CLAMP_TO_EDGE);
            return True;
        }
        return False;
    }
    method drawRegion_9($gl is copy, $viewHeight is copy, $x_src is copy, $y_src is copy, $width is copy, $height is copy, $x is copy, $y is copy, $z is copy) {
    }
    method draw_4($gl is copy, $x is copy, $y is copy, $z is copy) {
    }
    method getType_0() {
        return $jsf_OpenGLESImage__TYPE;
    }
    method toString_0() {
        my $graphicsStrings = JR.c('org::allbinary::graphics::GraphicsStrings').getInstance_0();
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.getName_0()).append_1(self.javax::microedition::lcdui::Image::toString_0()).append_1($graphicsStrings.jf_OPACITY).appendfloat_1($!jf_openGLESImageProperties.jf_alphaf).toString_0();
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESImage', org::allbinary::image::opengles::OpenGLESImage);

