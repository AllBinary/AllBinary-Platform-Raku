# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_ItemColorFactory;
my $jsf_ItemColorFactory__instance = Any;

class org::allbinary::graphics::ItemColorFactory is java::lang::Object {
    has $.jf_INVERT_PAINT is rw = 0;
    has $.jf_PAINT is rw = 0;
    has $.jf_TEXT_FIELD_NO_FOCUS is rw = 0;

    submethod TWEAK() { $jci_ItemColorFactory or org::allbinary::graphics::ItemColorFactory.jclinit; }

    method jclinit() {
        return if $jci_ItemColorFactory;
        $jci_ItemColorFactory = True;
        $jsf_ItemColorFactory__instance = JR.c('org::allbinary::graphics::ItemColorFactory').new.jinit_ItemColorFactory_0();
    }
    method jsget_instance() is rw { $jci_ItemColorFactory or org::allbinary::graphics::ItemColorFactory.jclinit; $jsf_ItemColorFactory__instance }

    method initFields_ItemColorFactory() {
        $!jf_INVERT_PAINT = JR.i32(0xFF000000);
        $!jf_PAINT = JR.i32(0xFFe07718);
        $!jf_TEXT_FIELD_NO_FOCUS = JR.i32(0x7F7F7F);
        self;
    }

    method jinit_ItemColorFactory_0() {
        self.jinit_Object_0();
        self.initFields_ItemColorFactory();
        self;
    }
    method getInstance_0() {
        $jci_ItemColorFactory or org::allbinary::graphics::ItemColorFactory.jclinit;
        return $jsf_ItemColorFactory__instance;
    }
}


JR.register('org::allbinary::graphics::ItemColorFactory', org::allbinary::graphics::ItemColorFactory);

