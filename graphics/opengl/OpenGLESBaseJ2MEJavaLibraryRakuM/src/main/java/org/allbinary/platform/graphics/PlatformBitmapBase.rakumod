# Generated Code Do Not Modify
# package org.allbinary.platform.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlatformBitmapBase;

class org::allbinary::platform::graphics::PlatformBitmapBase is java::lang::Object {

    submethod TWEAK() { $jci_PlatformBitmapBase or org::allbinary::platform::graphics::PlatformBitmapBase.jclinit; }

    method jclinit() {
        return if $jci_PlatformBitmapBase;
        $jci_PlatformBitmapBase = True;
    }

    method initFields_PlatformBitmapBase() {
        self;
    }

    method jinit_PlatformBitmapBase_0() {
        self.jinit_Object_0();
        self.initFields_PlatformBitmapBase();
        self;
    }
    method getImage_0() {
        return JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
    }
}


JR.register('org::allbinary::platform::graphics::PlatformBitmapBase', org::allbinary::platform::graphics::PlatformBitmapBase);

