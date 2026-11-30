# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_OpenGLESStrings;

class org::allbinary::graphics::opengles::OpenGLESStrings is java::lang::Object {

    submethod TWEAK() { $jci_OpenGLESStrings or org::allbinary::graphics::opengles::OpenGLESStrings.jclinit; }

    method jclinit() {
        return if $jci_OpenGLESStrings;
        $jci_OpenGLESStrings = True;
    }

    method initFields_OpenGLESStrings() {
        self;
    }

    method jinit_OpenGLESStrings_0() {
        self.jinit_Object_0();
        self.initFields_OpenGLESStrings();
        self;
    }
    method set_1($gl is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method initFont_3($gl is copy, $width is copy, $height is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method update_3($gl is copy, $width is copy, $height is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method drawChar_6($gl is copy, $graphics is copy, $character is copy, $x is copy, $y is copy, $anchor is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method drawChars_8($gl is copy, $graphics is copy, $data is copy, $offset is copy, $length is copy, $x is copy, $y is copy, $anchor is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method drawString_6($gl is copy, $graphics is copy, $string is copy, $x is copy, $y is copy, $anchor is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method drawSubstring_8($gl is copy, $graphics is copy, $string is copy, $offset is copy, $len is copy, $x is copy, $y is copy, $anchor is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method charWidth_1($ch is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method charsWidth_3($ch is copy, $offset is copy, $length is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method stringWidth_1($string is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method stringWidth_3($string is copy, $offset is copy, $len is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::graphics::opengles::OpenGLESStrings', org::allbinary::graphics::opengles::OpenGLESStrings);

