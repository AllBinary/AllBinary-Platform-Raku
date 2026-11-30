# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::ABCustomItem;
need org::allbinary::graphics::font::UpdateMyFontInterface;
my $jci_CustomCustomItem;

class org::allbinary::graphics::form::item::CustomCustomItem is org::allbinary::graphics::form::item::ABCustomItem does org::allbinary::graphics::font::UpdateMyFontInterface {
    has $.jf_updateMyFontProcessor is rw = Any;
    has $.jf_myFontProcessor is rw = Any;

    submethod TWEAK() { $jci_CustomCustomItem or org::allbinary::graphics::form::item::CustomCustomItem.jclinit; }

    method jclinit() {
        return if $jci_CustomCustomItem;
        $jci_CustomCustomItem = True;
        org::allbinary::graphics::form::item::ABCustomItem.jclinit;
    }

    method initFields_CustomCustomItem() {
        $!jf_updateMyFontProcessor = JR.c('org::allbinary::graphics::font::UpdateMyFontProcessor').new.jinit_UpdateMyFontProcessor_1(self);
        $!jf_myFontProcessor = $!jf_updateMyFontProcessor;
        self;
    }
    method jinit_CustomCustomItem_3($label is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ABCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_CustomCustomItem();
        self;
    }
    method updateMeasurement_1($graphics is copy) {
    }
}


JR.register('org::allbinary::graphics::form::item::CustomCustomItem', org::allbinary::graphics::form::item::CustomCustomItem);

