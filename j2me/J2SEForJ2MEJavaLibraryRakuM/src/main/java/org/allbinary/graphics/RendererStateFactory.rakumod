# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_RendererStateFactory;
my $jsf_RendererStateFactory__instance = Any;

class org::allbinary::graphics::RendererStateFactory is java::lang::Object {
    has $.jf_loaded is rw = False;
    has $.jf_surfaceChanged is rw = False;

    submethod TWEAK() { $jci_RendererStateFactory or org::allbinary::graphics::RendererStateFactory.jclinit; }

    method jclinit() {
        return if $jci_RendererStateFactory;
        $jci_RendererStateFactory = True;
        $jsf_RendererStateFactory__instance = JR.c('org::allbinary::graphics::RendererStateFactory').new.jinit_RendererStateFactory_0();
    }
    method jsget_instance() is rw { $jci_RendererStateFactory or org::allbinary::graphics::RendererStateFactory.jclinit; $jsf_RendererStateFactory__instance }

    method initFields_RendererStateFactory() {
        $!jf_loaded = False;
        $!jf_surfaceChanged = False;
        self;
    }

    method jinit_RendererStateFactory_0() {
        self.jinit_Object_0();
        self.initFields_RendererStateFactory();
        self;
    }
    method getInstance_0() {
        $jci_RendererStateFactory or org::allbinary::graphics::RendererStateFactory.jclinit;
        return $jsf_RendererStateFactory__instance;
    }
    method setLoaded_1($loaded is copy) {
        $!jf_loaded = $loaded;
    }
    method isLoaded_0() {
        return $!jf_loaded;
    }
    method setSurfaceChanged_1($initialized is copy) {
        $!jf_surfaceChanged = $initialized;
    }
    method isSurfaceChanged_0() {
        return $!jf_surfaceChanged;
    }
}


JR.register('org::allbinary::graphics::RendererStateFactory', org::allbinary::graphics::RendererStateFactory);

