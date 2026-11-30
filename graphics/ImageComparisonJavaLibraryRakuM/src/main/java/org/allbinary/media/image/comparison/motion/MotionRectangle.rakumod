# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Cloneable;
my $jci_MotionRectangle;

class org::allbinary::media::image::comparison::motion::MotionRectangle is java::lang::Object does java::lang::Cloneable {
    has $.jf_rectangle is rw = Any;
    has $.jf_pixelDeltaVector is rw = Any;

    submethod TWEAK() { $jci_MotionRectangle or org::allbinary::media::image::comparison::motion::MotionRectangle.jclinit; }

    method jclinit() {
        return if $jci_MotionRectangle;
        $jci_MotionRectangle = True;
    }

    method initFields_MotionRectangle() {
        self;
    }
    method jinit_MotionRectangle_1($rectangle is copy) {
        self.jinit_Object_0();
        self.initFields_MotionRectangle();
        self.setRectangle_1($rectangle);
        self.setPixelDeltaVector_1(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
        self;
    }
    method getRectangle_0() {
        return $!jf_rectangle;
    }
    method setRectangle_1($rectangle is copy) {
        $!jf_rectangle = $rectangle;
    }
    method getPixelDeltaVector_0() {
        return $!jf_pixelDeltaVector;
    }
    method setPixelDeltaVector_1($pixelDeltaVector is copy) {
        $!jf_pixelDeltaVector = $pixelDeltaVector;
    }
    method clone_0() {
        my $motionRectangle = JR.c('org::allbinary::media::image::comparison::motion::MotionRectangle').new.jinit_MotionRectangle_1(self.getRectangle_0().clone_0());
        $motionRectangle.setPixelDeltaVector_1(self.getPixelDeltaVector_0().clone_0());
        return $motionRectangle;
    }
}


JR.register('org::allbinary::media::image::comparison::motion::MotionRectangle', org::allbinary::media::image::comparison::motion::MotionRectangle);

