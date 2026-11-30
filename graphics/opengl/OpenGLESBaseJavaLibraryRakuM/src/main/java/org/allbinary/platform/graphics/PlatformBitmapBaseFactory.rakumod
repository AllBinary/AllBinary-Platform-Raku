# Generated Code Do Not Modify
# package org.allbinary.platform.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlatformBitmapBaseFactory;
my $jsf_PlatformBitmapBaseFactory__NULL_PLATFORM_BITMAP_BASE_FACTORY = Any;

class org::allbinary::platform::graphics::PlatformBitmapBaseFactory is java::lang::Object {

    submethod TWEAK() { $jci_PlatformBitmapBaseFactory or org::allbinary::platform::graphics::PlatformBitmapBaseFactory.jclinit; }

    method jclinit() {
        return if $jci_PlatformBitmapBaseFactory;
        $jci_PlatformBitmapBaseFactory = True;
        $jsf_PlatformBitmapBaseFactory__NULL_PLATFORM_BITMAP_BASE_FACTORY = JR.c('org::allbinary::platform::graphics::PlatformBitmapBaseFactory').new.jinit_PlatformBitmapBaseFactory_0();
    }
    method jsget_NULL_PLATFORM_BITMAP_BASE_FACTORY() is rw { $jci_PlatformBitmapBaseFactory or org::allbinary::platform::graphics::PlatformBitmapBaseFactory.jclinit; $jsf_PlatformBitmapBaseFactory__NULL_PLATFORM_BITMAP_BASE_FACTORY }

    method initFields_PlatformBitmapBaseFactory() {
        self;
    }

    method jinit_PlatformBitmapBaseFactory_0() {
        self.jinit_Object_0();
        self.initFields_PlatformBitmapBaseFactory();
        self;
    }
    method createBitmap_1($image is copy) {
        return JR.c('org::allbinary::platform::graphics::PlatformBitmapBase').jsget_NULL_PLATFORM_BITMAP_BASE;
    }
}


JR.register('org::allbinary::platform::graphics::PlatformBitmapBaseFactory', org::allbinary::platform::graphics::PlatformBitmapBaseFactory);

