# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemIndexDx;
my $jci_ScrollSelectionFormHorizontalDx;

class org::allbinary::graphics::form::ScrollSelectionFormHorizontalDx is org::allbinary::graphics::form::ItemIndexDx {
    has $.jf_scrollSelectionForm is rw = Any;

    submethod TWEAK() { $jci_ScrollSelectionFormHorizontalDx or org::allbinary::graphics::form::ScrollSelectionFormHorizontalDx.jclinit; }

    method jclinit() {
        return if $jci_ScrollSelectionFormHorizontalDx;
        $jci_ScrollSelectionFormHorizontalDx = True;
        org::allbinary::graphics::form::ItemIndexDx.jclinit;
    }

    method initFields_ScrollSelectionFormHorizontalDx() {
        self;
    }
    method jinit_ScrollSelectionFormHorizontalDx_1($scrollSelectionForm is copy) {
        self.jinit_ItemIndexDx_0();
        self.initFields_ScrollSelectionFormHorizontalDx();
        $!jf_scrollSelectionForm = $scrollSelectionForm;
        self;
    }
    method getDx_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return $!jf_scrollSelectionForm.getSelectedIndexForPointHorizontalDx_4($index, $item, $dx, $dy);
    }
}


JR.register('org::allbinary::graphics::form::ScrollSelectionFormHorizontalDx', org::allbinary::graphics::form::ScrollSelectionFormHorizontalDx);

