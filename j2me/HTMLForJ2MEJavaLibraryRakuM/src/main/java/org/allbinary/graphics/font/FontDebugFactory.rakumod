# Generated Code Do Not Modify
# package org.allbinary.graphics.font
use v6.d;
need JR;
need java::lang::Object;
my $jci_FontDebugFactory;
my $jsf_FontDebugFactory__instance = Any;

class org::allbinary::graphics::font::FontDebugFactory is java::lang::Object {

    submethod TWEAK() { $jci_FontDebugFactory or org::allbinary::graphics::font::FontDebugFactory.jclinit; }

    method jclinit() {
        return if $jci_FontDebugFactory;
        $jci_FontDebugFactory = True;
        $jsf_FontDebugFactory__instance = JR.c('org::allbinary::graphics::font::FontDebugFactory').new.jinit_FontDebugFactory_0();
    }
    method jsget_instance() is rw { $jci_FontDebugFactory or org::allbinary::graphics::font::FontDebugFactory.jclinit; $jsf_FontDebugFactory__instance }

    method initFields_FontDebugFactory() {
        self;
    }

    method jinit_FontDebugFactory_0() {
        self.jinit_Object_0();
        self.initFields_FontDebugFactory();
        self;
    }
    method getInstance_0() {
        $jci_FontDebugFactory or org::allbinary::graphics::font::FontDebugFactory.jclinit;
        return $jsf_FontDebugFactory__instance;
    }
    method setFont_2($font is copy, $graphics is copy) {
        $graphics.setFont_1($font);
    }
}


JR.register('org::allbinary::graphics::font::FontDebugFactory', org::allbinary::graphics::font::FontDebugFactory);

