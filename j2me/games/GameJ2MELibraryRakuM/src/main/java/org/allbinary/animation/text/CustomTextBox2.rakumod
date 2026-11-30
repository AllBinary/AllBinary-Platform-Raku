# Generated Code Do Not Modify
# package org.allbinary.animation.text
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::CustomTextBox;
my $jci_CustomTextBox2;

class org::allbinary::animation::text::CustomTextBox2 is org::allbinary::graphics::form::item::CustomTextBox {

    submethod TWEAK() { $jci_CustomTextBox2 or org::allbinary::animation::text::CustomTextBox2.jclinit; }

    method jclinit() {
        return if $jci_CustomTextBox2;
        $jci_CustomTextBox2 = True;
        org::allbinary::graphics::form::item::CustomTextBox.jclinit;
    }

    method initFields_CustomTextBox2() {
        self;
    }
    method jinit_CustomTextBox2_8($cmdListener is copy, $label is copy, $text is copy, $maxSize is copy, $constraints is copy, $font is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_CustomTextBox_8($cmdListener, $label, $text, $maxSize, $constraints, $font, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_CustomTextBox2();
        self.getTextFieldItem_0().setFocus_1(True);
        self;
    }
}


JR.register('org::allbinary::animation::text::CustomTextBox2', org::allbinary::animation::text::CustomTextBox2);

