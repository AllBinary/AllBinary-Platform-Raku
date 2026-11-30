# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_IntegerDimension;

class org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension is java::lang::Object {
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;

    submethod TWEAK() { $jci_IntegerDimension or org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension.jclinit; }

    method jclinit() {
        return if $jci_IntegerDimension;
        $jci_IntegerDimension = True;
    }

    method initFields_IntegerDimension() {
        self;
    }
    method jinit_IntegerDimension_2($width is copy, $height is copy) {
        self.jinit_Object_0();
        self.initFields_IntegerDimension();
        self.setWidth_1($width);
        self.setHeight_1($height);
        self;
    }
    method getWidth_0() {
        return $!jf_width;
    }
    method setWidth_1($width is copy) {
        $!jf_width = $width;
    }
    method getHeight_0() {
        return $!jf_height;
    }
    method setHeight_1($height is copy) {
        $!jf_height = $height;
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension', org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension);

