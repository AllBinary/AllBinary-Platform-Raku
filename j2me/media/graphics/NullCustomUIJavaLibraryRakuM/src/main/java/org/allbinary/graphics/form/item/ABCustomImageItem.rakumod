# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::ABCustomItem;
my $jci_ABCustomImageItem;

class org::allbinary::graphics::form::item::ABCustomImageItem is org::allbinary::graphics::form::item::ABCustomItem {
    has $.jf_yOffset is rw = 0;

    submethod TWEAK() { $jci_ABCustomImageItem or org::allbinary::graphics::form::item::ABCustomImageItem.jclinit; }

    method jclinit() {
        return if $jci_ABCustomImageItem;
        $jci_ABCustomImageItem = True;
        org::allbinary::graphics::form::item::ABCustomItem.jclinit;
    }

    method initFields_ABCustomImageItem() {
        $!jf_yOffset = 0;
        self;
    }
    method jinit_ABCustomImageItem_6($label is copy, $image is copy, $layout is copy, $altText is copy, $basicColor is copy, $yOffset is copy) {
        self.jinit_ABCustomItem_3($label, $basicColor, $basicColor);
        self.initFields_ABCustomImageItem();
        self;
    }
    method getImage_0() {
        return JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE;
    }
}


JR.register('org::allbinary::graphics::form::item::ABCustomImageItem', org::allbinary::graphics::form::item::ABCustomImageItem);

