# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::opengles::OpenGLESImage;
my $jci_OpenGLESGL11ExtImage;

class org::allbinary::image::opengles::OpenGLESGL11ExtImage is org::allbinary::image::opengles::OpenGLESImage {
    has $.jf_logUtil is rw = Any;
    has $.jf_a is rw = 0;
    has $.jf_rectangle is rw = Any;

    submethod TWEAK() { $jci_OpenGLESGL11ExtImage or org::allbinary::image::opengles::OpenGLESGL11ExtImage.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESGL11ExtImage;
        $jci_OpenGLESGL11ExtImage = True;
        org::allbinary::image::opengles::OpenGLESImage.jclinit;
    }

    method initFields_OpenGLESGL11ExtImage() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OpenGLESGL11ExtImage_3($image is copy, $bitmapFactory is copy, $textureFactory is copy) {
        self.jinit_OpenGLESImage_3($image, $bitmapFactory, $textureFactory);
        self.initFields_OpenGLESGL11ExtImage();
        self.onDisplayChangeEvent_1(JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().jf_displayChangeEvent);
        $!jf_rectangle = [0, self.getHeight_0(), self.getWidth_0(), JR.i32(-self.getHeight_0()),];
        self;
    }
    method onDisplayChangeEvent_1($displayChangeEvent is copy) {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'onResize');
            $!jf_a = JR.i32(JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().getLastHeight_0() - self.getHeight_0());
            CATCH { default {
                my $jcaughtN76028 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76028, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76028;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'onResize', $e);
                } else {
                    JR.throw($jcaughtN76028);
                }
            } }
        }
    }
    method set_1($gl is copy) {
        self.onDisplayChangeEvent_1(JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().jf_displayChangeEvent);
        my $gl11 = $gl;
        if (self.org::allbinary::image::opengles::OpenGLESImage::initTexture_1($gl11)) {
            self.jf_textureFactory.load_6($gl11, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, 0, self, 0, True);
            $gl11.glTexParameteriv_4(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, JR.c('javax::microedition::khronos::opengles::GL11Ext_jstatics').jsget_GL_TEXTURE_CROP_RECT_OES, $!jf_rectangle, 0);
            $gl11.glDisable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
            JR.c('org::allbinary::graphics::opengles::OpenGLLogUtil').getInstance_0().logError_2($gl11, self);
        }
    }
    method draw_4($gl is copy, $x is copy, $y is copy, $z is copy) {
        $gl.glEnable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
        $gl.glBindTexture_2(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, self.jf_openGLESImageProperties.jf_textureID);
        my $gl11Ext = $gl;
        $gl11Ext.glDrawTexfOES_5(JR.f32($x), JR.f32((JR.i32($!jf_a - $y))), JR.f32($z), JR.f32(self.getWidth_0()), JR.f32(self.getHeight_0()));
        $gl.glDisable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESGL11ExtImage', org::allbinary::image::opengles::OpenGLESGL11ExtImage);

