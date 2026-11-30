# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemIndexPaintable;
my $jci_ScrollSelectionFormVerticalPaintable;

class org::allbinary::graphics::form::ScrollSelectionFormVerticalPaintable is org::allbinary::graphics::form::ItemIndexPaintable {
    has $.jf_scrollSelectionForm is rw = Any;

    submethod TWEAK() { $jci_ScrollSelectionFormVerticalPaintable or org::allbinary::graphics::form::ScrollSelectionFormVerticalPaintable.jclinit; }

    method jclinit() {
        return if $jci_ScrollSelectionFormVerticalPaintable;
        $jci_ScrollSelectionFormVerticalPaintable = True;
        org::allbinary::graphics::form::ItemIndexPaintable.jclinit;
    }

    method initFields_ScrollSelectionFormVerticalPaintable() {
        self;
    }
    method jinit_ScrollSelectionFormVerticalPaintable_1($scrollSelectionForm is copy) {
        self.jinit_ItemIndexPaintable_0();
        self.initFields_ScrollSelectionFormVerticalPaintable();
        $!jf_scrollSelectionForm = $scrollSelectionForm;
        self;
    }
    method paint_5($graphics is copy, $index is copy, $item is copy, $dx is copy, $dy is copy) {
        return $!jf_scrollSelectionForm.paintItemVertical_5($graphics, $index, $item, $dx, $dy);
    }
}


JR.register('org::allbinary::graphics::form::ScrollSelectionFormVerticalPaintable', org::allbinary::graphics::form::ScrollSelectionFormVerticalPaintable);

