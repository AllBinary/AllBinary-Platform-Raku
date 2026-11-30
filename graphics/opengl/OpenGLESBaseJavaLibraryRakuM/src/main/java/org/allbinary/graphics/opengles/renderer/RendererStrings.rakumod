# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.renderer
use v6.d;
need JR;
need java::lang::Object;
my $jci_RendererStrings;
my $jsf_RendererStrings__instance = Any;

class org::allbinary::graphics::opengles::renderer::RendererStrings is java::lang::Object {
    has $.jf_ON_SURFACE_CREATED is rw = Any;
    has $.jf_ON_SURFACE_CHANGED is rw = Any;
    has $.jf_ON_DRAW_FRAME is rw = Any;
    has $.jf_ON_DRAW_FRAME_THREED is rw = Any;
    has $.jf_ON_DRAW_FRAME_2D is rw = Any;

    submethod TWEAK() { $jci_RendererStrings or org::allbinary::graphics::opengles::renderer::RendererStrings.jclinit; }

    method jclinit() {
        return if $jci_RendererStrings;
        $jci_RendererStrings = True;
        $jsf_RendererStrings__instance = JR.c('org::allbinary::graphics::opengles::renderer::RendererStrings').new.jinit_RendererStrings_0();
    }
    method jsget_instance() is rw { $jci_RendererStrings or org::allbinary::graphics::opengles::renderer::RendererStrings.jclinit; $jsf_RendererStrings__instance }

    method initFields_RendererStrings() {
        $!jf_ON_SURFACE_CREATED = 'onSurfaceCreated';
        $!jf_ON_SURFACE_CHANGED = 'onSurfaceChanged';
        $!jf_ON_DRAW_FRAME = 'onDrawFrame';
        $!jf_ON_DRAW_FRAME_THREED = 'onDrawFrameThreed';
        $!jf_ON_DRAW_FRAME_2D = 'onDrawFrame2d';
        self;
    }

    method jinit_RendererStrings_0() {
        self.jinit_Object_0();
        self.initFields_RendererStrings();
        self;
    }
    method getInstance_0() {
        $jci_RendererStrings or org::allbinary::graphics::opengles::renderer::RendererStrings.jclinit;
        return $jsf_RendererStrings__instance;
    }
}


JR.register('org::allbinary::graphics::opengles::renderer::RendererStrings', org::allbinary::graphics::opengles::renderer::RendererStrings);

