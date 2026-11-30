# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLFeatureFactory;
my $jsf_OpenGLFeatureFactory__instance = Any;

class org::allbinary::graphics::opengles::OpenGLFeatureFactory is java::lang::Object {
    has $.jf_OPENGL_OPTIONS is rw = Any;
    has $.jf_OPENGL is rw = Any;
    has $.jf_OPENGL_SURFACE_VIEW is rw = Any;
    has $.jf_OPENGL_2D is rw = Any;
    has $.jf_OPENGL_3D is rw = Any;
    has $.jf_OPENGL_2D_AND_3D is rw = Any;
    has $.jf_OPENGL_AUTO_SELECT is rw = Any;
    has $.jf_OPENGL_MINIMUM is rw = Any;
    has $.jf_OPENGL_AS_GAME_THREAD is rw = Any;
    has $.jf_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS is rw = Any;
    has $.jf_IMAGE_COLOR_DEPTH_4444 is rw = Any;
    has $.jf_IMAGE_COLOR_DEPTH_8888 is rw = Any;
    has $.jf_IMAGE_COLOR_DEPTH_565 is rw = Any;
    has $.jf_OPENGL_COLOR_DEPTH_4444 is rw = Any;
    has $.jf_OPENGL_COLOR_DEPTH_8888 is rw = Any;
    has $.jf_OPENGL_COLOR_DEPTH_565 is rw = Any;
    has $.jf_OPENGL_DRAW_TEXTURE is rw = Any;
    has $.jf_OPENGL_VERTEX_BUFFER_OBJECT is rw = Any;
    has $.jf_OPENGL_SIMPLE_OBJECT3D_PROCESSOR is rw = Any;
    has $.jf_OPENGL_COMPLEX_OBJECT3D_PROCESSOR is rw = Any;
    has $.jf_OPENGL_SIMPLE_TEXTURE_PROCESSOR is rw = Any;
    has $.jf_OPENGL_COMPLEX_TEXTURE_PROCESSOR is rw = Any;

    submethod TWEAK() { $jci_OpenGLFeatureFactory or org::allbinary::graphics::opengles::OpenGLFeatureFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLFeatureFactory;
        $jci_OpenGLFeatureFactory = True;
        $jsf_OpenGLFeatureFactory__instance = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').new.jinit_OpenGLFeatureFactory_0();
    }
    method jsget_instance() is rw { $jci_OpenGLFeatureFactory or org::allbinary::graphics::opengles::OpenGLFeatureFactory.jclinit; $jsf_OpenGLFeatureFactory__instance }

    method initFields_OpenGLFeatureFactory() {
        $!jf_OPENGL_OPTIONS = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('OpenGL Options');
        $!jf_OPENGL = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('OpenGL');
        $!jf_OPENGL_SURFACE_VIEW = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('GLSurfaceView');
        $!jf_OPENGL_2D = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('OpenGL 2D');
        $!jf_OPENGL_3D = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('OpenGL 3D');
        $!jf_OPENGL_2D_AND_3D = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('OpenGL 2D/3D');
        $!jf_OPENGL_AUTO_SELECT = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('Auto Select');
        $!jf_OPENGL_MINIMUM = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('Minimum');
        $!jf_OPENGL_AS_GAME_THREAD = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('As game thread');
        $!jf_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('As different threads');
        $!jf_IMAGE_COLOR_DEPTH_4444 = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('4444');
        $!jf_IMAGE_COLOR_DEPTH_8888 = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('8888');
        $!jf_IMAGE_COLOR_DEPTH_565 = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('565');
        $!jf_OPENGL_COLOR_DEPTH_4444 = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('4444');
        $!jf_OPENGL_COLOR_DEPTH_8888 = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('8888');
        $!jf_OPENGL_COLOR_DEPTH_565 = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('565');
        $!jf_OPENGL_DRAW_TEXTURE = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('GL_OES_draw_texture');
        $!jf_OPENGL_VERTEX_BUFFER_OBJECT = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('vertex_buffer_object');
        $!jf_OPENGL_SIMPLE_OBJECT3D_PROCESSOR = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('Simple Object3d Processor');
        $!jf_OPENGL_COMPLEX_OBJECT3D_PROCESSOR = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('Complex Object3d Processor');
        $!jf_OPENGL_SIMPLE_TEXTURE_PROCESSOR = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('Simple Texture Processor');
        $!jf_OPENGL_COMPLEX_TEXTURE_PROCESSOR = JR.c('org::allbinary::graphics::opengles::OpenGLFeature').new.jinit_OpenGLFeature_1('Complex Texture Processor');
        self;
    }
    method getInstance_0() {
        $jci_OpenGLFeatureFactory or org::allbinary::graphics::opengles::OpenGLFeatureFactory.jclinit;
        return $jsf_OpenGLFeatureFactory__instance;
    }
    method jinit_OpenGLFeatureFactory_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLFeatureFactory();
        self;
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLFeatureFactory', org::allbinary::graphics::opengles::OpenGLFeatureFactory);

