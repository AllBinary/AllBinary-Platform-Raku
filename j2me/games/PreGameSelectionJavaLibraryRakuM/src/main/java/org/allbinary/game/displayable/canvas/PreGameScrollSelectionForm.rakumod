# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::ScrollCurrentSelectionForm;
my $jci_PreGameScrollSelectionForm;

class org::allbinary::game::displayable::canvas::PreGameScrollSelectionForm is org::allbinary::graphics::form::ScrollCurrentSelectionForm {

    submethod TWEAK() { $jci_PreGameScrollSelectionForm or org::allbinary::game::displayable::canvas::PreGameScrollSelectionForm.jclinit; }

    method jclinit() {
        return if $jci_PreGameScrollSelectionForm;
        $jci_PreGameScrollSelectionForm = True;
        org::allbinary::graphics::form::ScrollCurrentSelectionForm.jclinit;
    }

    method initFields_PreGameScrollSelectionForm() {
        self;
    }
    method jinit_PreGameScrollSelectionForm_5($title is copy, $items is copy, $formPaintableFactory is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_ScrollCurrentSelectionForm_8($title, $items, $formPaintableFactory, 0, 3, False, $backgroundBasicColor, $foregroundBasicColor);
        self.initFields_PreGameScrollSelectionForm();
        self;
    }
    method init_1($rectangle is copy) {
        self.org::allbinary::graphics::form::ScrollCurrentSelectionForm::init_2($rectangle, JR.c('org::allbinary::graphics::form::FormTypeFactory').getInstance_0().jf_TEMP_HORIZONTAL_FORM);
    }
}


JR.register('org::allbinary::game::displayable::canvas::PreGameScrollSelectionForm', org::allbinary::game::displayable::canvas::PreGameScrollSelectionForm);

