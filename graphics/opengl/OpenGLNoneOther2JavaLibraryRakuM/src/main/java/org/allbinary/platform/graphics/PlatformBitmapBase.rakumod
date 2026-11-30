# Generated Code Do Not Modify
# package org.allbinary.platform.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlatformBitmapBase;
my $jsf_PlatformBitmapBase__NULL_PLATFORM_BITMAP_BASE = Any;

class org::allbinary::platform::graphics::PlatformBitmapBase is java::lang::Object {
    has $.jf_alpha is rw = 0;
    has $.jf_basicColor is rw = Any;

    submethod TWEAK() { $jci_PlatformBitmapBase or org::allbinary::platform::graphics::PlatformBitmapBase.jclinit; }

    method jclinit() {
        return if $jci_PlatformBitmapBase;
        $jci_PlatformBitmapBase = True;
        $jsf_PlatformBitmapBase__NULL_PLATFORM_BITMAP_BASE = JR.c('org::allbinary::platform::graphics::PlatformBitmapBase').new.jinit_PlatformBitmapBase_0();
    }
    method jsget_NULL_PLATFORM_BITMAP_BASE() is rw { $jci_PlatformBitmapBase or org::allbinary::platform::graphics::PlatformBitmapBase.jclinit; $jsf_PlatformBitmapBase__NULL_PLATFORM_BITMAP_BASE }

    method initFields_PlatformBitmapBase() {
        $!jf_alpha = 255;
        $!jf_basicColor = JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_NULL_COLOR;
        self;
    }

    method jinit_PlatformBitmapBase_0() {
        self.jinit_Object_0();
        self.initFields_PlatformBitmapBase();
        self;
    }
    method getWidth_0() {
        return 0;
    }
    method getHeight_0() {
        return 0;
    }
    method getImage_0() {
        return JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
    }
}


JR.register('org::allbinary::platform::graphics::PlatformBitmapBase', org::allbinary::platform::graphics::PlatformBitmapBase);

