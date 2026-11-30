# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::comparison::motion::MotionRectangles;
my $jci_ConstrainedMotionRectangles;
my $jsf_ConstrainedMotionRectangles__NAME = 'constrainedMotionRectangles_';

class org::allbinary::media::image::comparison::motion::ConstrainedMotionRectangles is org::allbinary::media::image::comparison::motion::MotionRectangles {
    has $.jf_logUtil is rw = Any;
    has $.jf_motionRectangleConstraintsInterface is rw = Any;

    submethod TWEAK() { $jci_ConstrainedMotionRectangles or org::allbinary::media::image::comparison::motion::ConstrainedMotionRectangles.jclinit; }

    method jclinit() {
        return if $jci_ConstrainedMotionRectangles;
        $jci_ConstrainedMotionRectangles = True;
        org::allbinary::media::image::comparison::motion::MotionRectangles.jclinit;
    }
    method jsget_NAME() is rw { $jci_ConstrainedMotionRectangles or org::allbinary::media::image::comparison::motion::ConstrainedMotionRectangles.jclinit; $jsf_ConstrainedMotionRectangles__NAME }

    method initFields_ConstrainedMotionRectangles() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ConstrainedMotionRectangles_2($motionRectangleConstraintsInterface is copy, $motionRectangles is copy) {
        self.jinit_MotionRectangles_2($jsf_ConstrainedMotionRectangles__NAME, $motionRectangles.getImageComparisonResult_0());
        self.initFields_ConstrainedMotionRectangles();
        self.setMotionRectangleConstraintsInterface_1($motionRectangleConstraintsInterface);
        self;
    }
    method applyMotionRectangleConstraints_1($motionRectangles is copy) {
        $!jf_logUtil.putF_3((JR.s('Start - Size Before: ') ~ JR.str($motionRectangles.getVector_0().size_0())), self, 'applyMotionRectangleConstraints');
        my $bufferedImageArray = $motionRectangles.getImageComparisonResult_0().getBufferedImages_0();
        my $bufferedImage = $bufferedImageArray[1];
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $vector2 = $motionRectangles.getVector_0();
        my $size = $vector2.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $motionRectangle = $vector2.get_1($index);
            my $rectangle = $motionRectangle.getRectangle_0();
            my $isTooSmall = self.getMotionRectangleConstraintsInterface_0().isTooSmall_1($rectangle);
            if ($isTooSmall) {
                next;
            }
            my $isAreaTooSmall = self.getMotionRectangleConstraintsInterface_0().isAreaTooSmall_1($rectangle);
            if ($isAreaTooSmall) {
                next;
            }
            my $isTooBig = self.getMotionRectangleConstraintsInterface_0().isTooBig_1($rectangle);
            if ($isTooBig) {
                next;
            }
            my $isValid = self.getMotionRectangleConstraintsInterface_0().isValid_3(self.getImageComparisonResult_0().getFrameTwo_0(), $bufferedImage, $motionRectangle.getRectangle_0());
            if ((!$isValid)) {
                next;
            }
            if (((((!$isTooSmall) && (!$isAreaTooSmall)) && (!$isTooBig)) && $isValid)) {
                $vector.add_1($motionRectangle);
            }
        }
        }
        self.setVector_1($vector);
    }
    method getMotionRectangleConstraintsInterface_0() {
        return $!jf_motionRectangleConstraintsInterface;
    }
    method setMotionRectangleConstraintsInterface_1($motionRectangleConstraintsInterface is copy) {
        $!jf_motionRectangleConstraintsInterface = $motionRectangleConstraintsInterface;
    }
}


JR.register('org::allbinary::media::image::comparison::motion::ConstrainedMotionRectangles', org::allbinary::media::image::comparison::motion::ConstrainedMotionRectangles);

