# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::image::comparison::ImageComparatorConstraintsInterface;
my $jci_ImageComparatorConstraints;

class org::allbinary::input::automation::module::ImageComparatorConstraints is java::lang::Object does org::allbinary::media::image::comparison::ImageComparatorConstraintsInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_avoidVector is rw = Any;
    has $.jf_maxNonMatchingPixelDeltas is rw = 0;
    has $.jf_doImageComparisonEveryNthFrame is rw = 0;

    submethod TWEAK() { $jci_ImageComparatorConstraints or org::allbinary::input::automation::module::ImageComparatorConstraints.jclinit; }

    method jclinit() {
        return if $jci_ImageComparatorConstraints;
        $jci_ImageComparatorConstraints = True;
    }

    method initFields_ImageComparatorConstraints() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ImageComparatorConstraints_1($doImageComparisonEveryNthFrame is copy) {
        self.jinit_Object_0();
        self.initFields_ImageComparatorConstraints();
        $!jf_doImageComparisonEveryNthFrame = $doImageComparisonEveryNthFrame;
        self.setAvoidVector_1(JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
        self;
    }
    method getAvoidVector_0() {
        return $!jf_avoidVector;
    }
    method isColorAllowed_3($frame is copy, $point is copy, $color is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    multi method isCollisionWithAvoidRectangles_1($rectangle is copy where { !.defined || JR.instanceOf($_, JR.c('java::awt::Rectangle')) }) {
        my $isCollsionWithAvoidRectangles = False;
        my $avoidVector = self.getAvoidVector_0();
        my $size = $avoidVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $avoidRectangle = $avoidVector.get_1($index);
            if (JR.c('org::allbinary::collision::RectangleCollisionUtil').isCollision_2($avoidRectangle, $rectangle)) {
                $isCollsionWithAvoidRectangles = True;
            }
        }
        }
        return $isCollsionWithAvoidRectangles;
    }
    multi method isCollisionWithAvoidRectangles_1($point is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::graphics::GPoint')) }) {
        my $isCollsionWithAvoidRectangles = False;
        my $avoidVector = self.getAvoidVector_0();
        my $size = $avoidVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $avoidRectangle = $avoidVector.get_1($index);
            if (JR.c('org::allbinary::collision::RectangleCollisionUtil').isCollision_2($avoidRectangle, $point)) {
                $isCollsionWithAvoidRectangles = True;
                last;
            }
        }
        }
        return $isCollsionWithAvoidRectangles;
    }
    method setAvoidVector_1($avoidVector is copy) {
        $!jf_avoidVector = $avoidVector;
    }
    method getMaxNonMatchingPixelDeltas_0() {
        return $!jf_maxNonMatchingPixelDeltas;
    }
    method setMaxNonMatchingPixelDeltas_1($maxNonMatchingPixelDeltas is copy) {
        $!jf_maxNonMatchingPixelDeltas = $maxNonMatchingPixelDeltas;
    }
    method isFrameAllowed_1($frame is copy) {
        my $remainder = (JR.irem((JR.i32($frame + 1)), $!jf_doImageComparisonEveryNthFrame));
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s((JR.s(' Frame: ') ~ JR.str($frame))) ~ JR.s(' remainder: '))) ~ JR.str($remainder))) ~ JR.s(' this.doImageComparisonEveryNthFrame: '))) ~ JR.str($!jf_doImageComparisonEveryNthFrame)), self, 'isCollisionWithAvoidRectangles');
        if (($remainder == 0)) {
            return True;
        } else {
            return False;
        }
    }
    method isImageValid_1($bufferedImage is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method log_0() {
        my $avoidVector = self.getAvoidVector_0();
        my $size = $avoidVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $avoidRectangle = $avoidVector.get_1($index);
            $!jf_logUtil.putF_3((JR.s('Avoid Rectangle: ') ~ JR.str($avoidRectangle)), self, 'log');
        }
        }
    }
}


JR.register('org::allbinary::input::automation::module::ImageComparatorConstraints', org::allbinary::input::automation::module::ImageComparatorConstraints);

