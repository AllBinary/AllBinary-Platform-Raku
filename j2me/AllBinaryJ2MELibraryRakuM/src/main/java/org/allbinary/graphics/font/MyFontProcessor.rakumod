# Generated Code Do Not Modify
# package org.allbinary.graphics.font
use v6.d;
need JR;
need java::lang::Object;
my $jci_MyFontProcessor;
my $jsf_MyFontProcessor__instance = Any;

class org::allbinary::graphics::font::MyFontProcessor is java::lang::Object {

    submethod TWEAK() { $jci_MyFontProcessor or org::allbinary::graphics::font::MyFontProcessor.jclinit; }

    method jclinit() {
        return if $jci_MyFontProcessor;
        $jci_MyFontProcessor = True;
        $jsf_MyFontProcessor__instance = JR.c('org::allbinary::graphics::font::MyFontProcessor').new.jinit_MyFontProcessor_0();
    }
    method jsget_instance() is rw { $jci_MyFontProcessor or org::allbinary::graphics::font::MyFontProcessor.jclinit; $jsf_MyFontProcessor__instance }

    method initFields_MyFontProcessor() {
        self;
    }

    method jinit_MyFontProcessor_0() {
        self.jinit_Object_0();
        self.initFields_MyFontProcessor();
        self;
    }
    method defaultCharWidth_1($font is copy) {
        $jci_MyFontProcessor or org::allbinary::graphics::font::MyFontProcessor.jclinit;
        return $font.charWidth_1(67);
    }
    method defaultStringWidth_2($font is copy, $size is copy) {
        $jci_MyFontProcessor or org::allbinary::graphics::font::MyFontProcessor.jclinit;
        return JR.arith('MULTIPLY', JR.c('org::allbinary::graphics::font::MyFontProcessor').defaultCharWidth_1($font), $size);
    }
    method getInstance_0() {
        $jci_MyFontProcessor or org::allbinary::graphics::font::MyFontProcessor.jclinit;
        return $jsf_MyFontProcessor__instance;
    }
    method process_1($graphics is copy) {
    }
}


JR.register('org::allbinary::graphics::font::MyFontProcessor', org::allbinary::graphics::font::MyFontProcessor);

