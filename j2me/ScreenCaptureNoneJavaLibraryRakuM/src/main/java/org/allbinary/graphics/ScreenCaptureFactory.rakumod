# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScreenCaptureFactory;
my $jsf_ScreenCaptureFactory__instance = Any;

class org::allbinary::graphics::ScreenCaptureFactory is java::lang::Object {

    submethod TWEAK() { $jci_ScreenCaptureFactory or org::allbinary::graphics::ScreenCaptureFactory.jclinit; }

    method jclinit() {
        return if $jci_ScreenCaptureFactory;
        $jci_ScreenCaptureFactory = True;
        $jsf_ScreenCaptureFactory__instance = JR.c('org::allbinary::graphics::ScreenCaptureNoneFactory').getInstance_0();
    }
    method jsget_instance() is rw { $jci_ScreenCaptureFactory or org::allbinary::graphics::ScreenCaptureFactory.jclinit; $jsf_ScreenCaptureFactory__instance }

    method initFields_ScreenCaptureFactory() {
        self;
    }

    method jinit_ScreenCaptureFactory_0() {
        self.jinit_Object_0();
        self.initFields_ScreenCaptureFactory();
        self;
    }
    method getInstance_0() {
        $jci_ScreenCaptureFactory or org::allbinary::graphics::ScreenCaptureFactory.jclinit;
        return $jsf_ScreenCaptureFactory__instance;
    }
}


JR.register('org::allbinary::graphics::ScreenCaptureFactory', org::allbinary::graphics::ScreenCaptureFactory);

