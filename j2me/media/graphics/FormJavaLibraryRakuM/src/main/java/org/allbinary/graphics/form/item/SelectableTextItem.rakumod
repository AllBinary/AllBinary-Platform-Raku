# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::ABTextItem;
my $jci_SelectableTextItem;

class org::allbinary::graphics::form::item::SelectableTextItem is org::allbinary::graphics::form::item::ABTextItem {

    submethod TWEAK() { $jci_SelectableTextItem or org::allbinary::graphics::form::item::SelectableTextItem.jclinit; }

    method jclinit() {
        return if $jci_SelectableTextItem;
        $jci_SelectableTextItem = True;
        org::allbinary::graphics::form::item::ABTextItem.jclinit;
    }

    method initFields_SelectableTextItem() {
        self;
    }
    method jinit_SelectableTextItem_5($label is copy, $layout is copy, $altText is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ABTextItem_5($label, $layout, $altText, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_SelectableTextItem();
        self;
    }
    method isFocusable_0() {
        return True;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        self.jf_myFontProcessor.process_1($graphics);
        my $stringComponent = self.getLabelStringComponent_0();
        if ((($stringComponent).defined)) {
            $graphics.setColor_1($stringComponent.getForegroundBasicColor_0().intValue_0());
        }
        $graphics.drawString_4(self.getLabel_0(), JR.i32($x + 2), $y, 0);
    }
}


JR.register('org::allbinary::graphics::form::item::SelectableTextItem', org::allbinary::graphics::form::item::SelectableTextItem);

