# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::item::ABTextItem;
my $jci_CommandTextItem;

class org::allbinary::graphics::form::item::CommandTextItem is org::allbinary::graphics::form::item::ABTextItem {
    has $.jf_command is rw = Any;

    submethod TWEAK() { $jci_CommandTextItem or org::allbinary::graphics::form::item::CommandTextItem.jclinit; }

    method jclinit() {
        return if $jci_CommandTextItem;
        $jci_CommandTextItem = True;
        org::allbinary::graphics::form::item::ABTextItem.jclinit;
    }

    method initFields_CommandTextItem() {
        self;
    }
    method jinit_CommandTextItem_5($command is copy, $layout is copy, $altText is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ABTextItem_5($command.getLabel_0(), $layout, $altText, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_CommandTextItem();
        $!jf_command = $command;
        self;
    }
    method isFocusable_0() {
        return True;
    }
    method getCommand_0() {
        return $!jf_command;
    }
}


JR.register('org::allbinary::graphics::form::item::CommandTextItem', org::allbinary::graphics::form::item::CommandTextItem);

