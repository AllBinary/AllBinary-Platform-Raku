# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemIndexDx;
my $jci_HorizontalItemIndexDx;

class org::allbinary::graphics::form::HorizontalItemIndexDx is org::allbinary::graphics::form::ItemIndexDx {
    has $.jf_scrollCurrentSelectionForm is rw = Any;

    submethod TWEAK() { $jci_HorizontalItemIndexDx or org::allbinary::graphics::form::HorizontalItemIndexDx.jclinit; }

    method jclinit() {
        return if $jci_HorizontalItemIndexDx;
        $jci_HorizontalItemIndexDx = True;
        org::allbinary::graphics::form::ItemIndexDx.jclinit;
    }

    method initFields_HorizontalItemIndexDx() {
        self;
    }
    method jinit_HorizontalItemIndexDx_1($scrollCurrentSelectionForm is copy) {
        self.jinit_ItemIndexDx_0();
        self.initFields_HorizontalItemIndexDx();
        $!jf_scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        self;
    }
    method getDx_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return $!jf_scrollCurrentSelectionForm.getXHorizontalForm_4($index, $item, $dx, $dy);
    }
}


JR.register('org::allbinary::graphics::form::HorizontalItemIndexDx', org::allbinary::graphics::form::HorizontalItemIndexDx);

