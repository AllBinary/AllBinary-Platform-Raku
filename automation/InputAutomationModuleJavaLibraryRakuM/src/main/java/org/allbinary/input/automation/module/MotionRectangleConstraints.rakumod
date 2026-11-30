# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::comparison::motion::MotionRectangleConstraintsInterface;
my $jci_MotionRectangleConstraints;

class org::allbinary::input::automation::module::MotionRectangleConstraints is java::lang::Object does org::allbinary::media::image::comparison::motion::MotionRectangleConstraintsInterface {
    has $.jf_minDimension is rw = Any;
    has $.jf_maxDimension is rw = Any;
    has $.jf_maxMotionRectangles is rw = 0;
    has $.jf_minArea is rw = 0;

    submethod TWEAK() { $jci_MotionRectangleConstraints or org::allbinary::input::automation::module::MotionRectangleConstraints.jclinit; }

    method jclinit() {
        return if $jci_MotionRectangleConstraints;
        $jci_MotionRectangleConstraints = True;
    }

    method initFields_MotionRectangleConstraints() {
        self;
    }
    method jinit_MotionRectangleConstraints_0() {
        self.jinit_Object_0();
        self.initFields_MotionRectangleConstraints();
        self;
    }
    method getMinDimension_0() {
        return $!jf_minDimension;
    }
    method getMaxDimension_0() {
        return $!jf_maxDimension;
    }
    method isTooSmall_1($rectangle is copy) {
        if ((($rectangle.jf_width < self.getMinDimension_0().jf_width) || ($rectangle.jf_height < self.getMinDimension_0().jf_height))) {
            return True;
        } else {
            return False;
        }
    }
    method isAreaTooSmall_1($rectangle is copy) {
        if ((JR.i32($rectangle.jf_width * $rectangle.jf_height) < self.getMinArea_0())) {
            return True;
        } else {
            return False;
        }
    }
    method isTooBig_1($rectangle is copy) {
        if ((($rectangle.jf_width > self.getMaxDimension_0().jf_width) || ($rectangle.jf_height > self.getMaxDimension_0().jf_height))) {
            return True;
        } else {
            return False;
        }
    }
    method isValid_3($frame is copy, $bufferedImage is copy, $rectangle is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method setMinDimension_1($minDimension is copy) {
        $!jf_minDimension = $minDimension;
    }
    method setMaxDimension_1($maxDimension is copy) {
        $!jf_maxDimension = $maxDimension;
    }
    method getMaxMotionRectangles_0() {
        return $!jf_maxMotionRectangles;
    }
    method setMaxMotionRectangles_1($maxMotionRectangles is copy) {
        $!jf_maxMotionRectangles = $maxMotionRectangles;
    }
    method getMinArea_0() {
        return $!jf_minArea;
    }
    method setMinArea_1($minArea is copy) {
        $!jf_minArea = $minArea;
    }
}


JR.register('org::allbinary::input::automation::module::MotionRectangleConstraints', org::allbinary::input::automation::module::MotionRectangleConstraints);

