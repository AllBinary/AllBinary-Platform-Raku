# Generated Code Do Not Modify
# package org.allbinary.image.opengles
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::opengles::OpenGLESImage;
my $jci_OpenGLESGL11VBOImage;

class org::allbinary::image::opengles::OpenGLESGL11VBOImage is org::allbinary::image::opengles::OpenGLESImage {
    has $.jf_glUtil is rw = Any;
    has $.jf_textureVertexFloatBuffer is rw = Any;
    has $.jf_regionRectangleFloatArray is rw = Any;
    has $.jf_regionRectangleVertexFloatBuffer is rw = Any;
    has $.jf_regionTextureRectangleFloatArray is rw = Any;
    has $.jf_regionTextureVertexFloatBuffer is rw = Any;

    submethod TWEAK() { $jci_OpenGLESGL11VBOImage or org::allbinary::image::opengles::OpenGLESGL11VBOImage.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESGL11VBOImage;
        $jci_OpenGLESGL11VBOImage = True;
        org::allbinary::image::opengles::OpenGLESImage.jclinit;
    }

    method initFields_OpenGLESGL11VBOImage() {
        $!jf_glUtil = JR.c('org::allbinary::opengles::GLUtil').getInstance_0();
        $!jf_textureVertexFloatBuffer = JR.c('java::nio::ByteBuffer').allocateDirect_1(JR.i32(JR.i32(4 * 4) * 2)).order_1(JR.c('java::nio::ByteOrder').nativeOrder_0()).asFloatBuffer_0();
        $!jf_regionRectangleFloatArray = [JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0), JR.f32(0.0e0),];
        $!jf_regionRectangleVertexFloatBuffer = JR.c('java::nio::ByteBuffer').allocateDirect_1(JR.i32(JR.i32(4 * 4) * 3)).order_1(JR.c('java::nio::ByteOrder').nativeOrder_0()).asFloatBuffer_0();
        $!jf_regionTextureRectangleFloatArray = JR.newArray(8, 0e0);
        $!jf_regionTextureVertexFloatBuffer = JR.c('java::nio::ByteBuffer').allocateDirect_1(JR.i32(JR.i32(4 * 4) * 2)).order_1(JR.c('java::nio::ByteOrder').nativeOrder_0()).asFloatBuffer_0();
        self;
    }
    method jinit_OpenGLESGL11VBOImage_3($image is copy, $bitmapFactory is copy, $textureFactory is copy) {
        self.jinit_OpenGLESImage_3($image, $bitmapFactory, $textureFactory);
        self.initFields_OpenGLESGL11VBOImage();
        self.initVertices_0();
        $!jf_regionRectangleVertexFloatBuffer.put_1(JR.c('java::nio::FloatBuffer').wrap_1($!jf_regionRectangleFloatArray));
        $!jf_regionTextureVertexFloatBuffer.put_1(JR.c('java::nio::FloatBuffer').wrap_1($!jf_regionTextureRectangleFloatArray));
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
            JR.c('org::allbinary::graphics::opengles::OpenGLLogUtil').getInstance_0().logError_2($gl10, self);
        }
    }
    method drawRegion_9($gl is copy, $viewHeight is copy, $x_src is copy, $y_src is copy, $width is copy, $height is copy, $x is copy, $y is copy, $z is copy) {
        $!jf_regionRectangleFloatArray[0] = JR.f32($x);
        $!jf_regionRectangleFloatArray[7] = JR.f32(JR.i32($viewHeight - $y));
        $!jf_regionRectangleFloatArray[1] = JR.f32($!jf_regionRectangleFloatArray[7] - $height);
        $!jf_regionRectangleFloatArray[3] = JR.f32(JR.f32($x) + $width);
        $!jf_regionRectangleFloatArray[4] = $!jf_regionRectangleFloatArray[1];
        $!jf_regionRectangleFloatArray[6] = JR.f32($x);
        $!jf_regionRectangleFloatArray[9] = $!jf_regionRectangleFloatArray[3];
        $!jf_regionRectangleFloatArray[10] = $!jf_regionRectangleFloatArray[7];
        $!jf_regionTextureRectangleFloatArray[0] = JR.f32(JR.ddiv($x_src, JR.f32(self.getWidth_0())));
        $!jf_regionTextureRectangleFloatArray[1] = JR.f32(JR.ddiv((JR.f32($y_src + $height)), JR.f32(self.getHeight_0())));
        $!jf_regionTextureRectangleFloatArray[2] = JR.f32(JR.ddiv((JR.f32($x_src + $width)), JR.f32(self.getWidth_0())));
        $!jf_regionTextureRectangleFloatArray[3] = $!jf_regionTextureRectangleFloatArray[1];
        $!jf_regionTextureRectangleFloatArray[4] = $!jf_regionTextureRectangleFloatArray[0];
        $!jf_regionTextureRectangleFloatArray[5] = JR.f32(JR.ddiv($y_src, JR.f32(self.getHeight_0())));
        $!jf_regionTextureRectangleFloatArray[6] = $!jf_regionTextureRectangleFloatArray[2];
        $!jf_regionTextureRectangleFloatArray[7] = $!jf_regionTextureRectangleFloatArray[5];
        $!jf_glUtil.position_2($!jf_regionRectangleVertexFloatBuffer, 0);
        $gl.glVertexPointer_4(3, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_FLOAT, 0, $!jf_regionRectangleVertexFloatBuffer);
        $gl.glEnableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_VERTEX_ARRAY);
        $gl.glEnable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
        $gl.glBindTexture_2(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, self.jf_openGLESImageProperties.jf_textureID);
        $gl.glEnableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_COORD_ARRAY);
        $!jf_glUtil.position_2($!jf_regionTextureVertexFloatBuffer, 0);
        $gl.glTexCoordPointer_4(2, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_FLOAT, 0, $!jf_regionTextureVertexFloatBuffer);
        $gl.glDrawArrays_3(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TRIANGLE_STRIP, 0, 4);
        $gl.glDisableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_VERTEX_ARRAY);
        $gl.glDisableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_COORD_ARRAY);
        $gl.glDisable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
    }
    method draw_4($gl is copy, $x is copy, $y is copy, $z is copy) {
        $!jf_regionRectangleFloatArray[0] = JR.f32($x);
        $!jf_regionRectangleFloatArray[7] = JR.f32((JR.i32(JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0().getLastHeight_0() - $y)));
        $!jf_regionRectangleFloatArray[1] = JR.f32($!jf_regionRectangleFloatArray[7] - JR.f32(self.getHeight_0()));
        $!jf_regionRectangleFloatArray[3] = JR.f32((JR.i32($x + self.getWidth_0())));
        $!jf_regionRectangleFloatArray[4] = $!jf_regionRectangleFloatArray[1];
        $!jf_regionRectangleFloatArray[6] = JR.f32($x);
        $!jf_regionRectangleFloatArray[9] = $!jf_regionRectangleFloatArray[3];
        $!jf_regionRectangleFloatArray[10] = $!jf_regionRectangleFloatArray[7];
        $!jf_glUtil.position_2($!jf_regionRectangleVertexFloatBuffer, 0);
        $gl.glVertexPointer_4(3, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_FLOAT, 0, $!jf_regionRectangleVertexFloatBuffer);
        $gl.glEnableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_VERTEX_ARRAY);
        $gl.glEnable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
        $gl.glBindTexture_2(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D, self.jf_openGLESImageProperties.jf_textureID);
        $gl.glEnableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_COORD_ARRAY);
        $!jf_glUtil.position_2($!jf_textureVertexFloatBuffer, 0);
        $gl.glTexCoordPointer_4(2, JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_FLOAT, 0, $!jf_textureVertexFloatBuffer);
        $gl.glDrawArrays_3(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TRIANGLE_STRIP, 0, 4);
        $gl.glDisableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_VERTEX_ARRAY);
        $gl.glDisableClientState_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_COORD_ARRAY);
        $gl.glDisable_1(JR.c('javax::microedition::khronos::opengles::GL10_jstatics').jsget_GL_TEXTURE_2D);
    }
}


JR.register('org::allbinary::image::opengles::OpenGLESGL11VBOImage', org::allbinary::image::opengles::OpenGLESGL11VBOImage);

