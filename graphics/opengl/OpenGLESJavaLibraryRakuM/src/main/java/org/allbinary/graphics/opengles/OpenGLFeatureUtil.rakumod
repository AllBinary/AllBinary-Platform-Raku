# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLFeatureUtil;
my $jsf_OpenGLFeatureUtil__instance = Any;

class org::allbinary::graphics::opengles::OpenGLFeatureUtil is java::lang::Object {
    has $.jf_anyThreed is rw = False;

    submethod TWEAK() { $jci_OpenGLFeatureUtil or org::allbinary::graphics::opengles::OpenGLFeatureUtil.jclinit; }

    method jclinit() {
        return if $jci_OpenGLFeatureUtil;
        $jci_OpenGLFeatureUtil = True;
        $jsf_OpenGLFeatureUtil__instance = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureUtil').new.jinit_OpenGLFeatureUtil_0();
    }
    method jsget_instance() is rw { $jci_OpenGLFeatureUtil or org::allbinary::graphics::opengles::OpenGLFeatureUtil.jclinit; $jsf_OpenGLFeatureUtil__instance }

    method initFields_OpenGLFeatureUtil() {
        self;
    }
    method getInstance_0() {
        $jci_OpenGLFeatureUtil or org::allbinary::graphics::opengles::OpenGLFeatureUtil.jclinit;
        return $jsf_OpenGLFeatureUtil__instance;
    }
    method jinit_OpenGLFeatureUtil_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLFeatureUtil();
        my $openGLConfiguration = JR.c('org::allbinary::graphics::opengles::OpenGLConfiguration').getInstance_0();
        my $features = JR.c('org::allbinary::game::configuration::feature::Features').getInstance_0();
        my $openGLFeatureFactory = JR.c('org::allbinary::graphics::opengles::OpenGLFeatureFactory').getInstance_0();
        $!jf_anyThreed = ($openGLConfiguration.isOpenGL_0() && (($features.isFeature_1($openGLFeatureFactory.jf_OPENGL_2D_AND_3D) || $features.isFeature_1($openGLFeatureFactory.jf_OPENGL_3D))));
        self;
    }
    method isAnyThreed_0() {
        return $!jf_anyThreed;
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLFeatureUtil', org::allbinary::graphics::opengles::OpenGLFeatureUtil);

