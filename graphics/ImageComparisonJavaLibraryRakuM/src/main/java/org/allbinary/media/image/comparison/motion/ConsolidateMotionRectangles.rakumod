# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::comparison::motion::MotionRectangles;
my $jci_ConsolidateMotionRectangles;
my $jsf_ConsolidateMotionRectangles__NAME = 'consolidatedMotionRectangles_';

class org::allbinary::media::image::comparison::motion::ConsolidateMotionRectangles is org::allbinary::media::image::comparison::motion::MotionRectangles {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ConsolidateMotionRectangles or org::allbinary::media::image::comparison::motion::ConsolidateMotionRectangles.jclinit; }

    method jclinit() {
        return if $jci_ConsolidateMotionRectangles;
        $jci_ConsolidateMotionRectangles = True;
        org::allbinary::media::image::comparison::motion::MotionRectangles.jclinit;
    }
    method jsget_NAME() is rw { $jci_ConsolidateMotionRectangles or org::allbinary::media::image::comparison::motion::ConsolidateMotionRectangles.jclinit; $jsf_ConsolidateMotionRectangles__NAME }

    method initFields_ConsolidateMotionRectangles() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ConsolidateMotionRectangles_1($motionRectangles is copy) {
        self.jinit_MotionRectangles_2($jsf_ConsolidateMotionRectangles__NAME, $motionRectangles.getImageComparisonResult_0());
        self.initFields_ConsolidateMotionRectangles();
        my $vector = $motionRectangles.getVector_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $motionRectangle = $vector.get_1($index);
            $vector.add_1($motionRectangle.clone_0());
        }
        }
        self.consolidateMotionRectangles_0();
        self;
    }
    method consolidateMotionRectangles_0() {
        my $vector = self.getVector_0();
        $!jf_logUtil.putF_3((JR.s('Start - Size Before: ') ~ JR.str($vector.size_0())), self, 'consolidateMotionRectangleConstraints');
        my $removeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $motionRectangle = $vector.get_1($index);
            {
                my $i = JR.i32($index + 1);
                loop (; ($i < $vector.size_0()); JR.inc('INT', $i, 1)) {
                my $motionRectangle2 = $vector.get_1($i);
                my $rectangle = $motionRectangle.getRectangle_0();
                my $rectangle2 = $motionRectangle2.getRectangle_0();
                my $x2 = JR.i32($rectangle.jf_x + $rectangle.jf_width);
                my $y2 = JR.i32($rectangle.jf_y + $rectangle.jf_height);
                my $rightX = JR.i32($rectangle2.jf_x + $rectangle2.jf_width);
                my $bottomY = JR.i32($rectangle2.jf_y + $rectangle2.jf_height);
                if ((((($rectangle.jf_x <= $rectangle2.jf_x) && ($rectangle.jf_y <= $rectangle2.jf_y)) && ($x2 >= $rightX)) && ($y2 >= $bottomY))) {
                    $removeVector.add_1($motionRectangle2);
                }
            }
            }
        }
        }
        self.remove_1($removeVector);
    }
    method remove_1($removeVector is copy) {
        my $vector = self.getVector_0();
        my $size = $removeVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $vector.remove_1($removeVector.get_1($index));
        }
        }
    }
}


JR.register('org::allbinary::media::image::comparison::motion::ConsolidateMotionRectangles', org::allbinary::media::image::comparison::motion::ConsolidateMotionRectangles);

