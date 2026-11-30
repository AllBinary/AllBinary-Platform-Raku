# Generated Code Do Not Modify
# package org.allbinary.graphics.draw
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_KeyValueDrawCharArray;

class org::allbinary::graphics::draw::KeyValueDrawCharArray is java::lang::Object does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_LABEL is rw = Any;
    has $.jf_labelX is rw = 0;
    has $.jf_valueX is rw = 0;
    has $.jf_value is rw = Any;
    has $.jf_len is rw = 0;

    submethod TWEAK() { $jci_KeyValueDrawCharArray or org::allbinary::graphics::draw::KeyValueDrawCharArray.jclinit; }

    method jclinit() {
        return if $jci_KeyValueDrawCharArray;
        $jci_KeyValueDrawCharArray = True;
    }

    method initFields_KeyValueDrawCharArray() {
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_value = JR.c('org::allbinary::logic::java::character::CharArrayFactory').getInstance_0().getZeroCharArray_0();
        self;
    }
    method jinit_KeyValueDrawCharArray_2($label is copy, $x is copy) {
        self.jinit_Object_0();
        self.initFields_KeyValueDrawCharArray();
        $!jf_LABEL = $label;
        $!jf_labelX = $x;
        self;
    }
    method updateMeasurement_1($graphics is copy) {
        my $labelWidth = JR.i32($graphics.getFont_0().stringWidth_1($!jf_LABEL) - $!jf_LABEL.length_0());
        $!jf_valueX = JR.i32($labelWidth + $!jf_labelX);
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::MyFontProcessor').getInstance_0();
    }
    method paint_2($graphics is copy, $y is copy) {
        $!jf_myFontProcessor.process_1($graphics);
        $graphics.drawString_4($!jf_LABEL, $!jf_labelX, $y, 0);
        $graphics.drawChars_6($!jf_value, 0, $!jf_len, $!jf_valueX, $y, 0);
    }
    method update_2($value is copy, $len is copy) {
        $!jf_value = $value;
        $!jf_len = $len;
    }
}


JR.register('org::allbinary::graphics::draw::KeyValueDrawCharArray', org::allbinary::graphics::draw::KeyValueDrawCharArray);

