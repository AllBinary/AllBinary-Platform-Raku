# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_ABCustomItem;
my $jsf_ABCustomItem__NULL_CUSTOM_ITEM = Any;

class org::allbinary::graphics::form::item::ABCustomItem is java::lang::Object {

    submethod TWEAK() { $jci_ABCustomItem or org::allbinary::graphics::form::item::ABCustomItem.jclinit; }

    method jclinit() {
        return if $jci_ABCustomItem;
        $jci_ABCustomItem = True;
        $jsf_ABCustomItem__NULL_CUSTOM_ITEM = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_NULL_CUSTOM_ITEM() is rw { $jci_ABCustomItem or org::allbinary::graphics::form::item::ABCustomItem.jclinit; $jsf_ABCustomItem__NULL_CUSTOM_ITEM }

    method initFields_ABCustomItem() {
        self;
    }
    method getNullInstance_0() {
        $jci_ABCustomItem or org::allbinary::graphics::form::item::ABCustomItem.jclinit;
        if ((JR.same($jsf_ABCustomItem__NULL_CUSTOM_ITEM, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_ABCustomItem__NULL_CUSTOM_ITEM = JR.c('org::allbinary::graphics::form::item::ABCustomItem').new.jinit_ABCustomItem_3(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
        }
        return $jsf_ABCustomItem__NULL_CUSTOM_ITEM;
    }
    method jinit_ABCustomItem_3($label is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_Object_0();
        self.initFields_ABCustomItem();
        self;
    }
    method setOwner_1($owner is copy) {
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
    }
    method paintUnselected_3($graphics is copy, $x is copy, $y is copy) {
    }
    method isFocusable_0() {
        return False;
    }
    method getLabel_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method setLabel_1($label is copy) {
    }
    method getHeight_0() {
        return 0;
    }
    method setHeight_1($height is copy) {
    }
    method getValue_0() {
        return JR.f32(0.0e0);
    }
    method setValue_1($value is copy) {
    }
    method getMinimumWidth_0() {
        return 0;
    }
    method getMinimumHeight_0() {
        return 0;
    }
    method preMeasurement_1($graphics is copy) {
    }
}


JR.register('org::allbinary::graphics::form::item::ABCustomItem', org::allbinary::graphics::form::item::ABCustomItem);

