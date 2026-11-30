# Generated Code Do Not Modify
# package org.allbinary.graphics.draw
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_KeyValueDrawString;

class org::allbinary::graphics::draw::KeyValueDrawString is java::lang::Object does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_myFontProcessor is rw = Any;
    has $.jf_LABEL is rw = Any;
    has $.jf_labelX is rw = 0;
    has $.jf_valueX is rw = 0;
    has $.jf_value is rw = Any;

    submethod TWEAK() { $jci_KeyValueDrawString or org::allbinary::graphics::draw::KeyValueDrawString.jclinit; }

    method jclinit() {
        return if $jci_KeyValueDrawString;
        $jci_KeyValueDrawString = True;
    }

    method initFields_KeyValueDrawString() {
        $!jf_myFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_value = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_KeyValueDrawString_2($label is copy, $x is copy) {
        self.jinit_Object_0();
        self.initFields_KeyValueDrawString();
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
        $graphics.drawString_4($!jf_value, $!jf_valueX, $y, 0);
    }
    method update_1($value is copy) {
        $!jf_value = $value;
    }
}


JR.register('org::allbinary::graphics::draw::KeyValueDrawString', org::allbinary::graphics::draw::KeyValueDrawString);

