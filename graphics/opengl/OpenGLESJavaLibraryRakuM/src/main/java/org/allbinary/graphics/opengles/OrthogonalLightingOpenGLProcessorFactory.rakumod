# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrthogonalLightingOpenGLProcessorFactory;
my $jsf_OrthogonalLightingOpenGLProcessorFactory__instance = Any;

class org::allbinary::graphics::opengles::OrthogonalLightingOpenGLProcessorFactory is java::lang::Object {
    has $.jf_sceneLightingOrthogonalModeOpenGLProcessor is rw = Any;
    has $.jf_sceneLightsOrthogonalModeOpenGLProcessor is rw = Any;

    submethod TWEAK() { $jci_OrthogonalLightingOpenGLProcessorFactory or org::allbinary::graphics::opengles::OrthogonalLightingOpenGLProcessorFactory.jclinit; }

    method jclinit() {
        return if $jci_OrthogonalLightingOpenGLProcessorFactory;
        $jci_OrthogonalLightingOpenGLProcessorFactory = True;
        $jsf_OrthogonalLightingOpenGLProcessorFactory__instance = JR.c('org::allbinary::graphics::opengles::OrthogonalLightingOpenGLProcessorFactory').new.jinit_OrthogonalLightingOpenGLProcessorFactory_0();
    }
    method jsget_instance() is rw { $jci_OrthogonalLightingOpenGLProcessorFactory or org::allbinary::graphics::opengles::OrthogonalLightingOpenGLProcessorFactory.jclinit; $jsf_OrthogonalLightingOpenGLProcessorFactory__instance }

    method initFields_OrthogonalLightingOpenGLProcessorFactory() {
        $!jf_sceneLightingOrthogonalModeOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        $!jf_sceneLightsOrthogonalModeOpenGLProcessor = JR.c('org::allbinary::graphics::opengles::NullOpenGLProcessorFactory').getInstance_0();
        self;
    }

    method jinit_OrthogonalLightingOpenGLProcessorFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrthogonalLightingOpenGLProcessorFactory();
        self;
    }
    method getInstance_0() {
        $jci_OrthogonalLightingOpenGLProcessorFactory or org::allbinary::graphics::opengles::OrthogonalLightingOpenGLProcessorFactory.jclinit;
        return $jsf_OrthogonalLightingOpenGLProcessorFactory__instance;
    }
}


JR.register('org::allbinary::graphics::opengles::OrthogonalLightingOpenGLProcessorFactory', org::allbinary::graphics::opengles::OrthogonalLightingOpenGLProcessorFactory);

