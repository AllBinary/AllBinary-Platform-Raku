# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemIndexDx;
my $jci_ScrollSelectionFormTempHorizontalDx;

class org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalDx is org::allbinary::graphics::form::ItemIndexDx {
    has $.jf_scrollSelectionForm is rw = Any;

    submethod TWEAK() { $jci_ScrollSelectionFormTempHorizontalDx or org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalDx.jclinit; }

    method jclinit() {
        return if $jci_ScrollSelectionFormTempHorizontalDx;
        $jci_ScrollSelectionFormTempHorizontalDx = True;
        org::allbinary::graphics::form::ItemIndexDx.jclinit;
    }

    method initFields_ScrollSelectionFormTempHorizontalDx() {
        self;
    }
    method jinit_ScrollSelectionFormTempHorizontalDx_1($scrollSelectionForm is copy) {
        self.jinit_ItemIndexDx_0();
        self.initFields_ScrollSelectionFormTempHorizontalDx();
        $!jf_scrollSelectionForm = $scrollSelectionForm;
        self;
    }
    method getDx_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return $!jf_scrollSelectionForm.getSelectedIndexForPointTempHorizontalDx_4($index, $item, $dx, $dy);
    }
}


JR.register('org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalDx', org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalDx);

