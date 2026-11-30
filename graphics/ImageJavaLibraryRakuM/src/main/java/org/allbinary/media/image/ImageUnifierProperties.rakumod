# Generated Code Do Not Modify
# package org.allbinary.media.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageUnifierProperties;

class org::allbinary::media::image::ImageUnifierProperties is java::lang::Object {
    has $.jf_rows is rw = Any;
    has $.jf_columns is rw = Any;
    has $.jf_imageUnifierCell is rw = Any;

    submethod TWEAK() { $jci_ImageUnifierProperties or org::allbinary::media::image::ImageUnifierProperties.jclinit; }

    method jclinit() {
        return if $jci_ImageUnifierProperties;
        $jci_ImageUnifierProperties = True;
    }

    method initFields_ImageUnifierProperties() {
        self;
    }
    method jinit_ImageUnifierProperties_0() {
        self.jinit_Object_0();
        self.initFields_ImageUnifierProperties();
        self;
    }
    method getWidth_0() {
        return JR.i32(self.getColumns_0().intValue_0() * self.getImageUnifierCell_0().getWidth_0().intValue_0());
    }
    method getHeight_0() {
        return JR.i32(self.getRows_0().intValue_0() * self.getImageUnifierCell_0().getHeight_0().intValue_0());
    }
    method getRows_0() {
        return $!jf_rows;
    }
    method setRows_1($rows is copy) {
        $!jf_rows = $rows;
    }
    method getColumns_0() {
        return $!jf_columns;
    }
    method setColumns_1($columns is copy) {
        $!jf_columns = $columns;
    }
    method getImageUnifierCell_0() {
        return $!jf_imageUnifierCell;
    }
    method setImageUnifierCell_1($imageUnifierCell is copy) {
        $!jf_imageUnifierCell = $imageUnifierCell;
    }
}


JR.register('org::allbinary::media::image::ImageUnifierProperties', org::allbinary::media::image::ImageUnifierProperties);

