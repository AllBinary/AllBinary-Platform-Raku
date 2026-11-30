# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemIndexDx;
my $jci_TempHorizontalItemIndexDx;

class org::allbinary::graphics::form::TempHorizontalItemIndexDx is org::allbinary::graphics::form::ItemIndexDx {
    has $.jf_scrollCurrentSelectionForm is rw = Any;

    submethod TWEAK() { $jci_TempHorizontalItemIndexDx or org::allbinary::graphics::form::TempHorizontalItemIndexDx.jclinit; }

    method jclinit() {
        return if $jci_TempHorizontalItemIndexDx;
        $jci_TempHorizontalItemIndexDx = True;
        org::allbinary::graphics::form::ItemIndexDx.jclinit;
    }

    method initFields_TempHorizontalItemIndexDx() {
        self;
    }
    method jinit_TempHorizontalItemIndexDx_1($scrollCurrentSelectionForm is copy) {
        self.jinit_ItemIndexDx_0();
        self.initFields_TempHorizontalItemIndexDx();
        $!jf_scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        self;
    }
    method getDx_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return $!jf_scrollCurrentSelectionForm.getXTempHorizontalForm_4($index, $item, $dx, $dy);
    }
}


JR.register('org::allbinary::graphics::form::TempHorizontalItemIndexDx', org::allbinary::graphics::form::TempHorizontalItemIndexDx);

