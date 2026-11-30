# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ItemIndexPaintable;
my $jci_ScrollSelectionFormTempHorizontalPaintable;

class org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalPaintable is org::allbinary::graphics::form::ItemIndexPaintable {
    has $.jf_scrollSelectionForm is rw = Any;

    submethod TWEAK() { $jci_ScrollSelectionFormTempHorizontalPaintable or org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalPaintable.jclinit; }

    method jclinit() {
        return if $jci_ScrollSelectionFormTempHorizontalPaintable;
        $jci_ScrollSelectionFormTempHorizontalPaintable = True;
        org::allbinary::graphics::form::ItemIndexPaintable.jclinit;
    }

    method initFields_ScrollSelectionFormTempHorizontalPaintable() {
        self;
    }
    method jinit_ScrollSelectionFormTempHorizontalPaintable_1($scrollSelectionForm is copy) {
        self.jinit_ItemIndexPaintable_0();
        self.initFields_ScrollSelectionFormTempHorizontalPaintable();
        $!jf_scrollSelectionForm = $scrollSelectionForm;
        self;
    }
    method paint_5($graphics is copy, $index is copy, $item is copy, $dx is copy, $dy is copy) {
        return $!jf_scrollSelectionForm.paintItemTempHorizontal_5($graphics, $index, $item, $dx, $dy);
    }
}


JR.register('org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalPaintable', org::allbinary::graphics::form::ScrollSelectionFormTempHorizontalPaintable);

