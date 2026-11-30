# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::comparison::motion::MotionRectangles;
my $jci_AllMotionRectangles;
my $jsf_AllMotionRectangles__NAME = 'allMotionRectangles_';

class org::allbinary::media::image::comparison::motion::AllMotionRectangles is org::allbinary::media::image::comparison::motion::MotionRectangles {

    submethod TWEAK() { $jci_AllMotionRectangles or org::allbinary::media::image::comparison::motion::AllMotionRectangles.jclinit; }

    method jclinit() {
        return if $jci_AllMotionRectangles;
        $jci_AllMotionRectangles = True;
        org::allbinary::media::image::comparison::motion::MotionRectangles.jclinit;
    }
    method jsget_NAME() is rw { $jci_AllMotionRectangles or org::allbinary::media::image::comparison::motion::AllMotionRectangles.jclinit; $jsf_AllMotionRectangles__NAME }

    method initFields_AllMotionRectangles() {
        self;
    }
    method jinit_AllMotionRectangles_1($imageComparisonResult is copy) {
        self.jinit_MotionRectangles_2($jsf_AllMotionRectangles__NAME, $imageComparisonResult);
        self.initFields_AllMotionRectangles();
        self.createMotionRectangles_1($imageComparisonResult);
        self;
    }
    method createMotionRectangles_1($imageComparisonInfo is copy) {
        my $vector = $imageComparisonInfo.getNonMatchingPixelVector_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $pixelDelta = $vector.get_1($index);
            self.addPixelDeltaToAMotionRectangle_1($pixelDelta);
        }
        }
    }
    method addPixelDeltaToExistingMotionRectangle_1($pixelDelta is copy) {
        my $vector = self.getVector_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $motionRectangle = $vector.get_1($index);
            if (self.shouldPixelDeltaPartOfMotionRectangle_2($motionRectangle, $pixelDelta)) {
                my $newWidth = JR.i32($pixelDelta.getPoint_0().getX_0() - $motionRectangle.getRectangle_0().jf_x);
                my $newHeight = JR.i32($pixelDelta.getPoint_0().getY_0() - $motionRectangle.getRectangle_0().jf_y);
                if (($newWidth < $motionRectangle.getRectangle_0().jf_width)) {
                    $newWidth = $motionRectangle.getRectangle_0().jf_width;
                }
                if (($newHeight < $motionRectangle.getRectangle_0().jf_height)) {
                    $newHeight = $motionRectangle.getRectangle_0().jf_height;
                }
                $motionRectangle.getRectangle_0().setSize_2($newWidth, $newHeight);
                return True;
            }
        }
        }
        return False;
    }
    method addPixelDeltaToAMotionRectangle_1($pixelDelta is copy) {
        if ((!self.addPixelDeltaToExistingMotionRectangle_1($pixelDelta))) {
            my $newRectangle = JR.c('org::allbinary::media::image::comparison::motion::Rectangle').new.jinit_Rectangle_4($pixelDelta.getPoint_0().getX_0(), $pixelDelta.getPoint_0().getY_0(), 1, 1);
            my $motionRectangle = JR.c('org::allbinary::media::image::comparison::motion::MotionRectangle').new.jinit_MotionRectangle_1($newRectangle);
            $motionRectangle.getPixelDeltaVector_0().add_1($pixelDelta);
            self.getVector_0().add_1($motionRectangle);
        }
    }
    method shouldPixelDeltaPartOfMotionRectangle_2($motionRectangle is copy, $pixelDelta is copy) {
        my $isPixelLeftOfTheRectangle = False;
        if (($motionRectangle.getRectangle_0().jf_y > $pixelDelta.getPoint_0().getY_0())) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('PixelAboveTheRectangle'));
        }
        if (($motionRectangle.getRectangle_0().jf_x > $pixelDelta.getPoint_0().getX_0())) {
            $isPixelLeftOfTheRectangle = True;
        }
        if ((!$isPixelLeftOfTheRectangle)) {
            return self.isPixelDeltaLikelyPartOfMotionRectangle_2($motionRectangle, $pixelDelta);
        }
        return False;
    }
    method isPixelDeltaLikelyPartOfMotionRectangle_2($motionRectangle is copy, $pixelDelta is copy) {
        my $maxX = JR.i32($motionRectangle.getRectangle_0().jf_x + $motionRectangle.getRectangle_0().jf_width);
        my $maxY = JR.i32($motionRectangle.getRectangle_0().jf_y + $motionRectangle.getRectangle_0().jf_height);
        my $horizontalDistance = JR.i32($pixelDelta.getPoint_0().getX_0() - $maxX);
        my $verticalDistance = JR.i32($pixelDelta.getPoint_0().getY_0() - $maxY);
        if ((($horizontalDistance < self.jf_MAX_PIXEL_DISTANCE_THRESHOLD) && ($verticalDistance < self.jf_MAX_PIXEL_DISTANCE_THRESHOLD))) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::media::image::comparison::motion::AllMotionRectangles', org::allbinary::media::image::comparison::motion::AllMotionRectangles);

