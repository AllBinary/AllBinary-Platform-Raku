# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::CustomCustomItem;
need org::allbinary::graphics::form::item::ABCustomItemInterface;
my $jci_ABTextItem;

class org::allbinary::graphics::form::item::ABTextItem is org::allbinary::graphics::form::item::CustomCustomItem does org::allbinary::graphics::form::item::ABCustomItemInterface {

    submethod TWEAK() { $jci_ABTextItem or org::allbinary::graphics::form::item::ABTextItem.jclinit; }

    method jclinit() {
        return if $jci_ABTextItem;
        $jci_ABTextItem = True;
        org::allbinary::graphics::form::item::CustomCustomItem.jclinit;
    }

    method initFields_ABTextItem() {
        self;
    }
    method jinit_ABTextItem_5($label is copy, $layout is copy, $altText is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_CustomCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_ABTextItem();
        self;
    }
    method keyPressed_1($keyCode is copy) {
    }
    method paintUnselected_3($graphics is copy, $x is copy, $y is copy) {
    }
    method getLabelStringComponent_0() {
        return JR.c('org::allbinary::graphics::form::item::ABStringComponent').jsget_NULL_STRING_COMPONENT;
    }
    method getMinimumWidth_0() {
        return self.org::allbinary::graphics::form::item::CustomCustomItem::getMinimumWidth_0();
    }
    method getMinimumHeight_0() {
        return self.org::allbinary::graphics::form::item::CustomCustomItem::getMinimumHeight_0();
    }
    method getLabel_0() {
        return self.org::allbinary::graphics::form::item::CustomCustomItem::getLabel_0();
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.org::allbinary::graphics::form::item::CustomCustomItem::paintXY_3($graphics, $x, $y);
    }
}


JR.register('org::allbinary::graphics::form::item::ABTextItem', org::allbinary::graphics::form::item::ABTextItem);

