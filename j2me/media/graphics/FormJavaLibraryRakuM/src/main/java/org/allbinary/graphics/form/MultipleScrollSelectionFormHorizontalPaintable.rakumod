# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemIndexPaintable;
my $jci_MultipleScrollSelectionFormHorizontalPaintable;

class org::allbinary::graphics::form::MultipleScrollSelectionFormHorizontalPaintable is org::allbinary::graphics::form::ItemIndexPaintable {
    has $.jf_multipleScrollSelectionForm is rw = Any;

    submethod TWEAK() { $jci_MultipleScrollSelectionFormHorizontalPaintable or org::allbinary::graphics::form::MultipleScrollSelectionFormHorizontalPaintable.jclinit; }

    method jclinit() {
        return if $jci_MultipleScrollSelectionFormHorizontalPaintable;
        $jci_MultipleScrollSelectionFormHorizontalPaintable = True;
        org::allbinary::graphics::form::ItemIndexPaintable.jclinit;
    }

    method initFields_MultipleScrollSelectionFormHorizontalPaintable() {
        self;
    }
    method jinit_MultipleScrollSelectionFormHorizontalPaintable_1($multipleScrollSelectionForm is copy) {
        self.jinit_ItemIndexPaintable_0();
        self.initFields_MultipleScrollSelectionFormHorizontalPaintable();
        $!jf_multipleScrollSelectionForm = $multipleScrollSelectionForm;
        self;
    }
    method paint_5($graphics is copy, $index is copy, $item is copy, $dx is copy, $dy is copy) {
        return $!jf_multipleScrollSelectionForm.paintHorizontal_5($graphics, $index, $item, $dx, $dy);
    }
}


JR.register('org::allbinary::graphics::form::MultipleScrollSelectionFormHorizontalPaintable', org::allbinary::graphics::form::MultipleScrollSelectionFormHorizontalPaintable);

