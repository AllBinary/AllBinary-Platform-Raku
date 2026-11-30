# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemIndexPaintable;
my $jci_MultipleScrollSelectionFormVerticalPaintable;

class org::allbinary::graphics::form::MultipleScrollSelectionFormVerticalPaintable is org::allbinary::graphics::form::ItemIndexPaintable {
    has $.jf_multipleScrollSelectionForm is rw = Any;

    submethod TWEAK() { $jci_MultipleScrollSelectionFormVerticalPaintable or org::allbinary::graphics::form::MultipleScrollSelectionFormVerticalPaintable.jclinit; }

    method jclinit() {
        return if $jci_MultipleScrollSelectionFormVerticalPaintable;
        $jci_MultipleScrollSelectionFormVerticalPaintable = True;
        org::allbinary::graphics::form::ItemIndexPaintable.jclinit;
    }

    method initFields_MultipleScrollSelectionFormVerticalPaintable() {
        self;
    }
    method jinit_MultipleScrollSelectionFormVerticalPaintable_1($multipleScrollSelectionForm is copy) {
        self.jinit_ItemIndexPaintable_0();
        self.initFields_MultipleScrollSelectionFormVerticalPaintable();
        $!jf_multipleScrollSelectionForm = $multipleScrollSelectionForm;
        self;
    }
    method paint_5($graphics is copy, $index is copy, $item is copy, $dx is copy, $dy is copy) {
        return $!jf_multipleScrollSelectionForm.paintVertical_5($graphics, $index, $item, $dx, $dy);
    }
}


JR.register('org::allbinary::graphics::form::MultipleScrollSelectionFormVerticalPaintable', org::allbinary::graphics::form::MultipleScrollSelectionFormVerticalPaintable);

