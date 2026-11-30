# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemIndexPaintable;
my $jci_ScrollSelectionFormHorizontalPaintable;

class org::allbinary::graphics::form::ScrollSelectionFormHorizontalPaintable is org::allbinary::graphics::form::ItemIndexPaintable {
    has $.jf_scrollSelectionForm is rw = Any;

    submethod TWEAK() { $jci_ScrollSelectionFormHorizontalPaintable or org::allbinary::graphics::form::ScrollSelectionFormHorizontalPaintable.jclinit; }

    method jclinit() {
        return if $jci_ScrollSelectionFormHorizontalPaintable;
        $jci_ScrollSelectionFormHorizontalPaintable = True;
        org::allbinary::graphics::form::ItemIndexPaintable.jclinit;
    }

    method initFields_ScrollSelectionFormHorizontalPaintable() {
        self;
    }
    method jinit_ScrollSelectionFormHorizontalPaintable_1($scrollSelectionForm is copy) {
        self.jinit_ItemIndexPaintable_0();
        self.initFields_ScrollSelectionFormHorizontalPaintable();
        $!jf_scrollSelectionForm = $scrollSelectionForm;
        self;
    }
    method paint_5($graphics is copy, $index is copy, $item is copy, $dx is copy, $dy is copy) {
        return $!jf_scrollSelectionForm.paintItemHorizontal_5($graphics, $index, $item, $dx, $dy);
    }
}


JR.register('org::allbinary::graphics::form::ScrollSelectionFormHorizontalPaintable', org::allbinary::graphics::form::ScrollSelectionFormHorizontalPaintable);

