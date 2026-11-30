# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_MultipleScrollSelectionFormRectPaintable;

class org::allbinary::graphics::form::MultipleScrollSelectionFormRectPaintable is org::allbinary::graphics::paint::Paintable {
    has $.jf_multipleScrollSelectionForm is rw = Any;

    submethod TWEAK() { $jci_MultipleScrollSelectionFormRectPaintable or org::allbinary::graphics::form::MultipleScrollSelectionFormRectPaintable.jclinit; }

    method jclinit() {
        return if $jci_MultipleScrollSelectionFormRectPaintable;
        $jci_MultipleScrollSelectionFormRectPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_MultipleScrollSelectionFormRectPaintable() {
        self;
    }
    method jinit_MultipleScrollSelectionFormRectPaintable_1($multipleScrollSelectionForm is copy) {
        self.jinit_Paintable_0();
        self.initFields_MultipleScrollSelectionFormRectPaintable();
        $!jf_multipleScrollSelectionForm = $multipleScrollSelectionForm;
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_multipleScrollSelectionForm.fillRect_1($graphics);
    }
}


JR.register('org::allbinary::graphics::form::MultipleScrollSelectionFormRectPaintable', org::allbinary::graphics::form::MultipleScrollSelectionFormRectPaintable);

