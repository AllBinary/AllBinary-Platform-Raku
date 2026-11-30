# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::platform::graphics::PlatformBitmapBaseFactory;
my $jci_OpenGLBitmapFactory;
my $jsf_OpenGLBitmapFactory__instance = Any;

class org::allbinary::graphics::OpenGLBitmapFactory is org::allbinary::platform::graphics::PlatformBitmapBaseFactory {
    has $.jf_ARGB_8888 is rw = Any;

    submethod TWEAK() { $jci_OpenGLBitmapFactory or org::allbinary::graphics::OpenGLBitmapFactory.jclinit; }

    method jclinit() {
        return if $jci_OpenGLBitmapFactory;
        $jci_OpenGLBitmapFactory = True;
        org::allbinary::platform::graphics::PlatformBitmapBaseFactory.jclinit;
        $jsf_OpenGLBitmapFactory__instance = JR.c('org::allbinary::graphics::OpenGLBitmapFactory').new.jinit_OpenGLBitmapFactory_0();
    }
    method jsget_instance() is rw { $jci_OpenGLBitmapFactory or org::allbinary::graphics::OpenGLBitmapFactory.jclinit; $jsf_OpenGLBitmapFactory__instance }

    method initFields_OpenGLBitmapFactory() {
        $!jf_ARGB_8888 = JR.c('org::allbinary::graphics::OpenGLBitmapConfig').new.jinit_OpenGLBitmapConfig_1(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
        self;
    }

    method jinit_OpenGLBitmapFactory_0() {
        self.jinit_PlatformBitmapBaseFactory_0();
        self.initFields_OpenGLBitmapFactory();
        self;
    }
    method getInstance_0() {
        $jci_OpenGLBitmapFactory or org::allbinary::graphics::OpenGLBitmapFactory.jclinit;
        return $jsf_OpenGLBitmapFactory__instance;
    }
    method createBitmap_3($width is copy, $height is copy, $config is copy) {
        return JR.c('org::allbinary::graphics::OpenGLBitmap').new.jinit_OpenGLBitmap_1(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
    }
    method decodeStream_1($inputStream is copy) {
        return JR.c('org::allbinary::graphics::OpenGLBitmap').new.jinit_OpenGLBitmap_1(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
    }
    method createBitmap_1($image is copy) {
        return JR.c('org::allbinary::graphics::OpenGLBitmap').new.jinit_OpenGLBitmap_1(JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT);
    }
}


JR.register('org::allbinary::graphics::OpenGLBitmapFactory', org::allbinary::graphics::OpenGLBitmapFactory);

