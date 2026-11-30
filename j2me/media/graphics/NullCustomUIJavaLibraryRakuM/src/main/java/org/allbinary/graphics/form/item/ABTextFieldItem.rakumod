# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::ABTextItem;
my $jci_ABTextFieldItem;

class org::allbinary::graphics::form::item::ABTextFieldItem is org::allbinary::graphics::form::item::ABTextItem {
    has $.jf_font is rw = Any;

    submethod TWEAK() { $jci_ABTextFieldItem or org::allbinary::graphics::form::item::ABTextFieldItem.jclinit; }

    method jclinit() {
        return if $jci_ABTextFieldItem;
        $jci_ABTextFieldItem = True;
        org::allbinary::graphics::form::item::ABTextItem.jclinit;
    }

    method initFields_ABTextFieldItem() {
        self;
    }
    method jinit_ABTextFieldItem_10($canvas is copy, $visitor is copy, $label is copy, $value is copy, $maxSize is copy, $layout is copy, $altText is copy, $font is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ABTextItem_5($label, $layout, $altText, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_ABTextFieldItem();
        $!jf_font = $font;
        self;
    }
    method getLabel_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method setLabel_1($label is copy) {
    }
    method getString_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method setString_1($string is copy) {
    }
    method setFocus_1($state is copy) {
    }
    method getFontHeight_0() {
        return $!jf_font.getHeight_0();
    }
    method setBackgroundBasicColorP_1($basicColor is copy) {
    }
    method setForegroundBasicColorP_1($basicColor is copy) {
    }
}


JR.register('org::allbinary::graphics::form::item::ABTextFieldItem', org::allbinary::graphics::form::item::ABTextFieldItem);

