# Generated Code Do Not Modify
# package org.allbinary.vector
use v6.d;
need JR;
need java::lang::Object;
my $jci_VectorInfo;

class org::allbinary::vector::VectorInfo is java::lang::Object {
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;
    has $.jf_points is rw = Any;
    has $.jf_totalFrames is rw = 0;

    submethod TWEAK() { $jci_VectorInfo or org::allbinary::vector::VectorInfo.jclinit; }

    method jclinit() {
        return if $jci_VectorInfo;
        $jci_VectorInfo = True;
    }

    method initFields_VectorInfo() {
        self;
    }
    method jinit_VectorInfo_4($width is copy, $height is copy, $points is copy, $totalFrames is copy) {
        self.jinit_Object_0();
        self.initFields_VectorInfo();
        $!jf_width = $width;
        $!jf_height = $height;
        $!jf_points = $points;
        $!jf_totalFrames = $totalFrames;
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
    method getPoints_0() {
        return $!jf_points;
    }
    method setPoints_1($points is copy) {
        $!jf_points = $points;
    }
    method getTotalFrames_0() {
        return $!jf_totalFrames;
    }
    method setTotalFrames_1($totalFrames is copy) {
        $!jf_totalFrames = $totalFrames;
    }
}


JR.register('org::allbinary::vector::VectorInfo', org::allbinary::vector::VectorInfo);

