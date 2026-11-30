# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_CanvasTreeLabel;

class org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel is java::lang::Object {
    has $.jf_label is rw = Any;

    submethod TWEAK() { $jci_CanvasTreeLabel or org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel.jclinit; }

    method jclinit() {
        return if $jci_CanvasTreeLabel;
        $jci_CanvasTreeLabel = True;
    }

    method initFields_CanvasTreeLabel() {
        self;
    }
    method jinit_CanvasTreeLabel_1($str is copy) {
        self.jinit_Object_0();
        self.initFields_CanvasTreeLabel();
        $!jf_label = $str;
        self;
    }
    method toString_0() {
        return $!jf_label;
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel', org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel);

