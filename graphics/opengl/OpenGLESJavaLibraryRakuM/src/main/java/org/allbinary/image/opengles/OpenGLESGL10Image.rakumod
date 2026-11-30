# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::opengles::OpenGLESImage;
need org::allbinary::image::opengles::OpenGLESImageDraw;
my $jci_OpenGLESGL10Image;
my $jci_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1;

class org::allbinary::image::opengles::OpenGLESGL10Image is org::allbinary::image::opengles::OpenGLESImage {
    has $.jf_textureVertexFloatBuffer is rw = Any;
    has $.jf_realOpenGLESImageDraw is rw = Any;
    has $.jf_openGLESImageDraw is rw = Any;

    submethod TWEAK() { $jci_OpenGLESGL10Image or org::allbinary::image::opengles::OpenGLESGL10Image.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESGL10Image;
        $jci_OpenGLESGL10Image = True;
        org::allbinary::image::opengles::OpenGLESImage.jclinit;
    }

    method initFields_OpenGLESGL10Image() {
        $!jf_textureVertexFloatBuffer = JR.c('java::nio::ByteBuffer').allocateDirect_1(JR.i32(JR.i32(4 * 4) * 2)).order_1(JR.c('java::nio::ByteOrder').nativeOrder_0()).asFloatBuffer_0();
        $!jf_realOpenGLESImageDraw = JR.c('org::allbinary::image::opengles::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1').new.jinit_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1_1(self);
        $!jf_openGLESImageDraw = JR.c('org::allbinary::image::opengles::OpenGLESImageDraw').getInstance_0();
        self;
    }
    method jinit_OpenGLESGL10Image_3($image is copy, $bitmapFactory is copy, $textureFactory is copy) {
        self.jinit_OpenGLESImage_3($image, $bitmapFactory, $textureFactory);
        self.initFields_OpenGLESGL10Image();
        self.initVertices_0();
        self;
    }
    method initVertices_0() {
        $!jf_textureVertexFloatBuffer.put_1(JR.f32(0.0e0));
        $!jf_textureVertexFloatBuffer.put_1(JR.f32(1.0e0));
        $!jf_textureVertexFloatBuffer.put_1(JR.f32(1.0e0));
        $!jf_textureVertexFloatBuffer.put_1(JR.f32(1.0e0));
        $!jf_textureVertexFloatBuffer.put_1(JR.f32(0.0e0));
        $!jf_textureVertexFloatBuffer.put_1(JR.f32(0.0e0));
        $!jf_textureVertexFloatBuffer.put_1(JR.f32(1.0e0));
        $!jf_textureVertexFloatBuffer.put_1(JR.f32(0.0e0));
        $!jf_textureVertexFloatBuffer.rewind_0();
    }
    method set_1($gl is copy) {
        my $gl10 = $gl;
        if (self.org::allbinary::image::opengles::OpenGLESImage::initTexture_1($gl10)) {
            self.jf_textureFactory.load_6($gl10, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, 0, self, 0, True);
            $gl10.glDisable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
            $!jf_openGLESImageDraw = $!jf_realOpenGLESImageDraw;
            JR.c('org::allbinary::graphics::opengles::OpenGLLogUtil').getInstance_0().logError_2($gl10, self);
        }
    }
    method drawRegion_9($gl is copy, $viewHeight is copy, $x_src is copy, $y_src is copy, $width is copy, $height is copy, $x is copy, $y is copy, $z is copy) {
        $!jf_openGLESImageDraw.drawRegion_9($gl, $viewHeight, $x_src, $y_src, $width, $height, $x, $y, $z);
    }
    method draw_4($gl is copy, $x is copy, $y is copy, $z is copy) {
        $!jf_openGLESImageDraw.draw_4($gl, $x, $y, $z);
    }
}

class org::allbinary::image::opengles::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 is org::allbinary::image::opengles::OpenGLESImageDraw {
    has $.jf_jouter is rw = Any;
    has $.jf_glUtil is rw = Any;
    has $.jf_displayInfoSingleton is rw = Any;
    has $.jf_textureVertexFloatBuffer is rw = Any;
    has $.jf_regionTextureRectangleFloatArray is rw = Any;
    has $.jf_regionTextureVertexFloatBuffer is rw = Any;
    has $.jf_regionRectangleFloatArray is rw = Any;
    has $.jf_regionRectangleVertexFloatBuffer is rw = Any;
    has $.jf_openGLESImageProperties is rw = Any;

    submethod TWEAK() { $jci_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 or org::allbinary::image::opengles::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1;
        $jci_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 = True;
        org::allbinary::image::opengles::OpenGLESImageDraw.jclinit;
    }

    method initFields_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1() {
        self;
    }
        method jinit_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1_1($jouter is copy) {
            self.jinit_OpenGLESImageDraw_0();
            self.initFields_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1();
            $!jf_jouter = $jouter;
            $!jf_glUtil = JR.c('org::allbinary::opengles::GLUtil').getInstance_0();
            $!jf_displayInfoSingleton = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
            $!jf_textureVertexFloatBuffer = $jouter.jf_textureVertexFloatBuffer;
            $!jf_regionTextureRectangleFloatArray = JR.newArray(8, 0e0);
            $!jf_regionTextureVertexFloatBuffer = JR.c('java::nio::ByteBuffer').allocateDirect_1(JR.i32(JR.i32(4 * 4) * 2)).order_1(JR.c('java::nio::ByteOrder').nativeOrder_0()).asFloatBuffer_0();
            $!jf_regionRectangleFloatArray = [JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0),];
            $!jf_regionRectangleVertexFloatBuffer = JR.c('java::nio::ByteBuffer').allocateDirect_1(JR.i32(JR.i32(4 * 4) * 3)).order_1(JR.c('java::nio::ByteOrder').nativeOrder_0()).asFloatBuffer_0();
            $!jf_openGLESImageProperties = $jouter.jf_openGLESImageProperties;
            self;
        }
        method drawRegion_9($gl is copy, $viewHeight is copy, $x_src is copy, $y_src is copy, $width is copy, $height is copy, $x is copy, $y is copy, $z is copy) {
            my $imageWidth = $!jf_jouter.getWidth_0();
            my $imageHeight = $!jf_jouter.getHeight_0();
            $!jf_regionRectangleFloatArray[7] = JR.f32($viewHeight);
            $!jf_regionRectangleFloatArray[1] = JR.f32($!jf_regionRectangleFloatArray[7] - $height);
            $!jf_regionRectangleFloatArray[3] = $width;
            $!jf_regionRectangleFloatArray[4] = $!jf_regionRectangleFloatArray[1];
            $!jf_regionRectangleFloatArray[9] = $!jf_regionRectangleFloatArray[3];
            $!jf_regionRectangleFloatArray[10] = $!jf_regionRectangleFloatArray[7];
            $!jf_regionTextureRectangleFloatArray[0] = JR.f32(JR.ddiv($x_src, JR.f32($imageWidth)));
            $!jf_regionTextureRectangleFloatArray[1] = JR.f32(JR.ddiv((JR.f32($y_src + $height)), JR.f32($imageHeight)));
            $!jf_regionTextureRectangleFloatArray[2] = JR.f32(JR.ddiv((JR.f32($x_src + $width)), JR.f32($imageWidth)));
            $!jf_regionTextureRectangleFloatArray[3] = $!jf_regionTextureRectangleFloatArray[1];
            $!jf_regionTextureRectangleFloatArray[4] = $!jf_regionTextureRectangleFloatArray[0];
            $!jf_regionTextureRectangleFloatArray[5] = JR.f32(JR.ddiv($y_src, JR.f32($imageHeight)));
            $!jf_regionTextureRectangleFloatArray[6] = $!jf_regionTextureRectangleFloatArray[2];
            $!jf_regionTextureRectangleFloatArray[7] = $!jf_regionTextureRectangleFloatArray[5];
            my $u_center = JR.f32(JR.ddiv((JR.f32($!jf_regionTextureRectangleFloatArray[0] + $!jf_regionTextureRectangleFloatArray[2])), JR.f32(2.0e0)));
            my $v_center = JR.f32(JR.ddiv((JR.f32($!jf_regionTextureRectangleFloatArray[5] + $!jf_regionTextureRectangleFloatArray[1])), JR.f32(2.0e0)));
            $!jf_glUtil.rotateUVs_4($!jf_regionTextureRectangleFloatArray, JR.f32(JR.i32(-$!jf_openGLESImageProperties.jf_angle)), $u_center, $v_center);
            $gl.glPushMatrix_0();
            my $imageProcessor = $!jf_jouter.jf_imageProcessor;
            $!jf_jouter.jf_openGLESImageTranslate.translate_4($gl, $!jf_jouter, JR.f32($x), JR.f32(JR.i32(-$y)));
            $imageProcessor.scale_3($gl, $!jf_openGLESImageProperties.jf_scaleX, $!jf_openGLESImageProperties.jf_scaleY);
            $imageProcessor.colorMask_5($gl, $!jf_openGLESImageProperties.jf_redf, $!jf_openGLESImageProperties.jf_greenf, $!jf_openGLESImageProperties.jf_bluef, $!jf_openGLESImageProperties.jf_alphaf);
            $!jf_jouter.jf_openGLESImageTranslate.translate2_2($gl, $!jf_jouter);
            $!jf_regionRectangleVertexFloatBuffer.put_1($!jf_regionRectangleFloatArray);
            $!jf_glUtil.position_2($!jf_regionRectangleVertexFloatBuffer, 0);
            $gl.glVertexPointer_4(3, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_FLOAT, 0, $!jf_regionRectangleVertexFloatBuffer);
            $gl.glEnableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_VERTEX_ARRAY);
            $gl.glEnable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
            $gl.glBindTexture_2(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, $!jf_openGLESImageProperties.jf_textureID);
            $gl.glEnableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_COORD_ARRAY);
            $!jf_regionTextureVertexFloatBuffer.put_1($!jf_regionTextureRectangleFloatArray);
            $!jf_glUtil.position_2($!jf_regionTextureVertexFloatBuffer, 0);
            $gl.glTexCoordPointer_4(2, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_FLOAT, 0, $!jf_regionTextureVertexFloatBuffer);
            $gl.glDrawArrays_3(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TRIANGLE_STRIP, 0, 4);
            $gl.glDisableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_VERTEX_ARRAY);
            $gl.glDisableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_COORD_ARRAY);
            $gl.glDisable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
            $gl.glPopMatrix_0();
        }
        method draw_4($gl is copy, $x is copy, $y is copy, $z is copy) {
            my $width = $!jf_jouter.getWidth_0();
            my $height = $!jf_jouter.getHeight_0();
            $!jf_regionRectangleFloatArray[7] = JR.f32($!jf_displayInfoSingleton.getLastHeight_0());
            $!jf_regionRectangleFloatArray[1] = JR.f32($!jf_regionRectangleFloatArray[7] - JR.f32($height));
            $!jf_regionRectangleFloatArray[3] = JR.f32($width);
            $!jf_regionRectangleFloatArray[4] = $!jf_regionRectangleFloatArray[1];
            $!jf_regionRectangleFloatArray[9] = $!jf_regionRectangleFloatArray[3];
            $!jf_regionRectangleFloatArray[10] = $!jf_regionRectangleFloatArray[7];
            $!jf_regionTextureRectangleFloatArray[0] = JR.f32(0.0e0);
            $!jf_regionTextureRectangleFloatArray[1] = JR.f32(1.0e0);
            $!jf_regionTextureRectangleFloatArray[2] = JR.f32(1.0e0);
            $!jf_regionTextureRectangleFloatArray[3] = JR.f32(1.0e0);
            $!jf_regionTextureRectangleFloatArray[4] = JR.f32(0.0e0);
            $!jf_regionTextureRectangleFloatArray[5] = JR.f32(0.0e0);
            $!jf_regionTextureRectangleFloatArray[6] = JR.f32(1.0e0);
            $!jf_regionTextureRectangleFloatArray[7] = JR.f32(0.0e0);
            $gl.glPushMatrix_0();
            $!jf_jouter.jf_openGLESImageTranslate.translate_4($gl, $!jf_jouter, JR.f32($x), JR.f32(JR.i32(-$y)));
            my $imageProcessor = $!jf_jouter.jf_imageProcessor;
            $imageProcessor.scale_3($gl, $!jf_openGLESImageProperties.jf_scaleX, $!jf_openGLESImageProperties.jf_scaleY);
            $imageProcessor.colorMask_5($gl, $!jf_openGLESImageProperties.jf_redf, $!jf_openGLESImageProperties.jf_greenf, $!jf_openGLESImageProperties.jf_bluef, $!jf_openGLESImageProperties.jf_alphaf);
            $!jf_jouter.jf_openGLESImageTranslate.translate2_2($gl, $!jf_jouter);
            $!jf_regionRectangleVertexFloatBuffer.put_1($!jf_regionRectangleFloatArray);
            $!jf_glUtil.position_2($!jf_regionRectangleVertexFloatBuffer, 0);
            $gl.glVertexPointer_4(3, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_FLOAT, 0, $!jf_regionRectangleVertexFloatBuffer);
            $gl.glEnableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_VERTEX_ARRAY);
            $gl.glEnable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
            $gl.glBindTexture_2(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, $!jf_openGLESImageProperties.jf_textureID);
            $gl.glEnableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_COORD_ARRAY);
            $!jf_glUtil.rotateUVs_4($!jf_regionTextureRectangleFloatArray, JR.f32(JR.i32(-$!jf_openGLESImageProperties.jf_angle)), JR.f32(0.5e0), JR.f32(0.5e0));
            $!jf_glUtil.position_2($!jf_textureVertexFloatBuffer, 0);
            $!jf_textureVertexFloatBuffer.put_1($!jf_regionTextureRectangleFloatArray);
            $!jf_glUtil.position_2($!jf_textureVertexFloatBuffer, 0);
            $gl.glTexCoordPointer_4(2, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_FLOAT, 0, $!jf_textureVertexFloatBuffer);
            $gl.glDrawArrays_3(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TRIANGLE_STRIP, 0, 4);
            $gl.glDisableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_VERTEX_ARRAY);
            $gl.glDisableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_COORD_ARRAY);
            $gl.glDisable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
            $gl.glPopMatrix_0();
        }
}


JR.register('org::allbinary::image::opengles::OpenGLESGL10Image', org::allbinary::image::opengles::OpenGLESGL10Image);
JR.register('org::allbinary::image::opengles::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1', org::allbinary::image::opengles::OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1);

