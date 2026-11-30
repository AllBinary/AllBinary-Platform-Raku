# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemIndexDx;
my $jci_VerticalItemIndexDx;

class org::allbinary::graphics::form::VerticalItemIndexDx is org::allbinary::graphics::form::ItemIndexDx {
    has $.jf_scrollCurrentSelectionForm is rw = Any;

    submethod TWEAK() { $jci_VerticalItemIndexDx or org::allbinary::graphics::form::VerticalItemIndexDx.jclinit; }

    method jclinit() {
        return if $jci_VerticalItemIndexDx;
        $jci_VerticalItemIndexDx = True;
        org::allbinary::graphics::form::ItemIndexDx.jclinit;
    }

    method initFields_VerticalItemIndexDx() {
        self;
    }
    method jinit_VerticalItemIndexDx_1($scrollCurrentSelectionForm is copy) {
        self.jinit_ItemIndexDx_0();
        self.initFields_VerticalItemIndexDx();
        $!jf_scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        self;
    }
    method getDx_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return $!jf_scrollCurrentSelectionForm.getXVerticalForm_4($index, $item, $dx, $dy);
    }
}


JR.register('org::allbinary::graphics::form::VerticalItemIndexDx', org::allbinary::graphics::form::VerticalItemIndexDx);

