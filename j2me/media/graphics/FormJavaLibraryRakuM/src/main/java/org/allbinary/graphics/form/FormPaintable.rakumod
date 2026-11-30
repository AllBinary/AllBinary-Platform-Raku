# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_FormPaintable;

class org::allbinary::graphics::form::FormPaintable is org::allbinary::graphics::paint::Paintable {
    has $.jf_form is rw = Any;

    submethod TWEAK() { $jci_FormPaintable or org::allbinary::graphics::form::FormPaintable.jclinit; }

    method jclinit() {
        return if $jci_FormPaintable;
        $jci_FormPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_FormPaintable() {
        self;
    }
    method jinit_FormPaintable_1($form is copy) {
        self.jinit_Paintable_0();
        self.initFields_FormPaintable();
        $!jf_form = $form;
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_form.paint_1($graphics);
    }
    method getForm_0() {
        return $!jf_form;
    }
}


JR.register('org::allbinary::graphics::form::FormPaintable', org::allbinary::graphics::form::FormPaintable);

