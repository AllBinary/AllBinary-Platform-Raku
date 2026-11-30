# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_MotionRectangles;

class org::allbinary::media::image::comparison::motion::MotionRectangles is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_rectangleVector is rw = Any;
    has $.jf_imageComparisonResult is rw = Any;
    has $.jf_MAX_PIXEL_DISTANCE_THRESHOLD is rw = 0;

    submethod TWEAK() { $jci_MotionRectangles or org::allbinary::media::image::comparison::motion::MotionRectangles.jclinit; }

    method jclinit() {
        return if $jci_MotionRectangles;
        $jci_MotionRectangles = True;
    }

    method initFields_MotionRectangles() {
        $!jf_MAX_PIXEL_DISTANCE_THRESHOLD = 2;
        self;
    }
    method jinit_MotionRectangles_2($name is copy, $imageComparisonResult is copy) {
        self.jinit_Object_0();
        self.initFields_MotionRectangles();
        $!jf_name = $name;
        self.setImageComparisonResult_1($imageComparisonResult);
        self.setVector_1(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
        self;
    }
    method getVector_0() {
        return $!jf_rectangleVector;
    }
    method setVector_1($rectangleVector is copy) {
        $!jf_rectangleVector = $rectangleVector;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getImageComparisonResult_0() {
        return $!jf_imageComparisonResult;
    }
    method setImageComparisonResult_1($imageComparisonResult is copy) {
        $!jf_imageComparisonResult = $imageComparisonResult;
    }
}


JR.register('org::allbinary::media::image::comparison::motion::MotionRectangles', org::allbinary::media::image::comparison::motion::MotionRectangles);

