# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemIndexDx;
my $jci_ScrollSelectionFormVericalDx;

class org::allbinary::graphics::form::ScrollSelectionFormVericalDx is org::allbinary::graphics::form::ItemIndexDx {
    has $.jf_scrollSelectionForm is rw = Any;

    submethod TWEAK() { $jci_ScrollSelectionFormVericalDx or org::allbinary::graphics::form::ScrollSelectionFormVericalDx.jclinit; }

    method jclinit() {
        return if $jci_ScrollSelectionFormVericalDx;
        $jci_ScrollSelectionFormVericalDx = True;
        org::allbinary::graphics::form::ItemIndexDx.jclinit;
    }

    method initFields_ScrollSelectionFormVericalDx() {
        self;
    }
    method jinit_ScrollSelectionFormVericalDx_1($scrollSelectionForm is copy) {
        self.jinit_ItemIndexDx_0();
        self.initFields_ScrollSelectionFormVericalDx();
        $!jf_scrollSelectionForm = $scrollSelectionForm;
        self;
    }
    method getDx_4($index is copy, $item is copy, $dx is copy, $dy is copy) {
        return $!jf_scrollSelectionForm.getSelectedIndexForPointVerticalDx_4($index, $item, $dx, $dy);
    }
}


JR.register('org::allbinary::graphics::form::ScrollSelectionFormVericalDx', org::allbinary::graphics::form::ScrollSelectionFormVericalDx);

