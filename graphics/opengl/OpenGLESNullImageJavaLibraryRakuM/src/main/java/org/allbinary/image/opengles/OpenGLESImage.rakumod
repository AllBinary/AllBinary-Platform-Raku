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
    has $.jf_commonStrings is rw = Any;
    has $.jf_textureFactory is rw = Any;
    has $.jf_openGLBitmap is rw = Any;
    has $.jf_openGLESImageProperties is rw = Any;
    has $.jf_imageProcessor is rw = Any;
    has $.jf_openGLESImageTranslate is rw = Any;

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
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_openGLESImageProperties = JR.c('org::allbinary::image::opengles::OpenGLESImageProperties').new.jinit_OpenGLESImageProperties_0();
        $!jf_imageProcessor = JR.c('org::allbinary::image::opengles::OpenGLESImageProcessor').getInstance_0();
        $!jf_openGLESImageTranslate = JR.c('org::allbinary::image::opengles::OpenGLESImageTranslate').getInstance_0();
        self;
    }
    method jinit_OpenGLESImage_3($image is copy, $bitmapFactory is copy, $textureFactory is copy) {
        self.jinit_Image_0();
        self.initFields_OpenGLESImage();
        $!jf_openGLBitmap = $bitmapFactory.createBitmap_1($image);
        $!jf_textureFactory = $textureFactory;
        self;
    }
    method set_1($gl is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($!jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method initTexture_1($gl is copy) {
        return False;
    }
    method drawRegion_9($gl is copy, $viewHeight is copy, $x_src is copy, $y_src is copy, $width is copy, $height is copy, $x is copy, $y is copy, $z is copy) {
    }
    method draw_4($gl is copy, $x is copy, $y is copy, $z is copy) {
    }
    method getType_0() {
        return $jsf_OpenGLESImage__TYPE;
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESImage', org::allbinary::image::opengles::OpenGLESImage);

