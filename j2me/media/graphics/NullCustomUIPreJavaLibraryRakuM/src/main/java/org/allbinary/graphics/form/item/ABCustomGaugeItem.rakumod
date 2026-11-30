# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::ABCustomItem;
my $jci_ABCustomGaugeItem;
my $jsf_ABCustomGaugeItem__NULL_GAUGE_ITEM = Any;

class org::allbinary::graphics::form::item::ABCustomGaugeItem is org::allbinary::graphics::form::item::ABCustomItem {

    submethod TWEAK() { $jci_ABCustomGaugeItem or org::allbinary::graphics::form::item::ABCustomGaugeItem.jclinit; }

    method jclinit() {
        return if $jci_ABCustomGaugeItem;
        $jci_ABCustomGaugeItem = True;
        org::allbinary::graphics::form::item::ABCustomItem.jclinit;
        $jsf_ABCustomGaugeItem__NULL_GAUGE_ITEM = JR.c('org::allbinary::graphics::form::item::ABCustomGaugeItem').new.jinit_ABCustomGaugeItem_5(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, 1, 0, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_BLACK, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE);
    }
    method jsget_NULL_GAUGE_ITEM() is rw { $jci_ABCustomGaugeItem or org::allbinary::graphics::form::item::ABCustomGaugeItem.jclinit; $jsf_ABCustomGaugeItem__NULL_GAUGE_ITEM }

    method initFields_ABCustomGaugeItem() {
        self;
    }
    method jinit_ABCustomGaugeItem_5($label is copy, $maxValue is copy, $initialValue is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ABCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_ABCustomGaugeItem();
        self;
    }
}


JR.register('org::allbinary::graphics::form::item::ABCustomGaugeItem', org::allbinary::graphics::form::item::ABCustomGaugeItem);

