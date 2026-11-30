# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageUnifierCell;

class org::allbinary::media::image::ImageUnifierCell is java::lang::Object {
    has $.jf_width is rw = Any;
    has $.jf_height is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierCell or org::allbinary::media::image::ImageUnifierCell.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierCell;
        $jci_ImageUnifierCell = True;
    }

    method initFields_ImageUnifierCell() {
        self;
    }
    method jinit_ImageUnifierCell_2($width is copy, $height is copy) {
        self.jinit_Object_0();
        self.initFields_ImageUnifierCell();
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


JR.register('org::allbinary::media::image::ImageUnifierCell', org::allbinary::media::image::ImageUnifierCell);

