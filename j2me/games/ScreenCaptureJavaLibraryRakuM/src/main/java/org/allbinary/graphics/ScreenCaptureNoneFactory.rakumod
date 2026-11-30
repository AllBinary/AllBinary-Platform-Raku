# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_ScreenCaptureNoneFactory;
my $jsf_ScreenCaptureNoneFactory__instance = Any;

class org::allbinary::graphics::ScreenCaptureNoneFactory is java::lang::Object {

    submethod TWEAK() { $jci_ScreenCaptureNoneFactory or org::allbinary::graphics::ScreenCaptureNoneFactory.jclinit; }

    method jclinit() {
        return if $jci_ScreenCaptureNoneFactory;
        $jci_ScreenCaptureNoneFactory = True;
        $jsf_ScreenCaptureNoneFactory__instance = JR.c('org::allbinary::graphics::ScreenCapture').new.jinit_ScreenCapture_0();
    }
    method jsget_instance() is rw { $jci_ScreenCaptureNoneFactory or org::allbinary::graphics::ScreenCaptureNoneFactory.jclinit; $jsf_ScreenCaptureNoneFactory__instance }

    method initFields_ScreenCaptureNoneFactory() {
        self;
    }

    method jinit_ScreenCaptureNoneFactory_0() {
        self.jinit_Object_0();
        self.initFields_ScreenCaptureNoneFactory();
        self;
    }
    method getInstance_0() {
        $jci_ScreenCaptureNoneFactory or org::allbinary::graphics::ScreenCaptureNoneFactory.jclinit;
        return $jsf_ScreenCaptureNoneFactory__instance;
    }
}


JR.register('org::allbinary::graphics::ScreenCaptureNoneFactory', org::allbinary::graphics::ScreenCaptureNoneFactory);

