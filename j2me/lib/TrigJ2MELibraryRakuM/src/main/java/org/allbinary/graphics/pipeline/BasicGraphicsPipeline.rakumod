# Generated Code Do Not Modify
# package org.allbinary.graphics.pipeline
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicGraphicsPipeline;

class org::allbinary::graphics::pipeline::BasicGraphicsPipeline is java::lang::Object {
    has $.jf_pointBasicArrayList is rw = Any;
    has $.jf_noDecimalTrigTable is rw = Any;

    submethod TWEAK() { $jci_BasicGraphicsPipeline or org::allbinary::graphics::pipeline::BasicGraphicsPipeline.jclinit; }

    method jclinit() {
        return if $jci_BasicGraphicsPipeline;
        $jci_BasicGraphicsPipeline = True;
    }

    method initFields_BasicGraphicsPipeline() {
        $!jf_noDecimalTrigTable = JR.c('org::allbinary::math::NoDecimalTrigTable').getInstance_0();
        self;
    }
    method jinit_BasicGraphicsPipeline_1($points is copy) {
        self.jinit_Object_0();
        self.initFields_BasicGraphicsPipeline();
        $!jf_pointBasicArrayList = $points;
        self;
    }
    method setInitMatrix_1($points is copy) {
        $!jf_pointBasicArrayList = $points;
    }
    method createMatrix_0() {
    }
    method translate_2($x is copy, $y is copy) {
        my $newBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $!jf_pointBasicArrayList.size_0();
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        my $secondPoint = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $secondPoint = $!jf_pointBasicArrayList.jf_objectArray[$index];
            if (($secondPoint.getX_0() != 1000)) {
                $newBasicArrayList.add_1($pointFactory.createXY_2(JR.i32($secondPoint.getX_0() + $x), JR.i32($secondPoint.getY_0() + $y)));
            } else {
                $newBasicArrayList.add_1($secondPoint);
            }
        }
        }
        $!jf_pointBasicArrayList = $newBasicArrayList;
    }
    method rotateToAngle_1($angle is copy) {
        self.rotate_1($angle.getValue_0());
    }
    method rotate_1($angle is copy) {
        my $newBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $secondPoint = Any;
        my $y = 0;
        my $secondX = 0;
        my $secondY = 0;
        my $point = Any;
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        my $size = $!jf_pointBasicArrayList.size_0();
        my $sin = 0;
        my $cos = 0;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $secondPoint = $!jf_pointBasicArrayList.jf_objectArray[$index];
            if (($secondPoint.getX_0() != 1000)) {
                $sin = $!jf_noDecimalTrigTable.sin_1($angle);
                $cos = $!jf_noDecimalTrigTable.cos_1($angle);
                $y = JR.i64($secondPoint.getY_0() * $sin);
                $secondX = JR.i64((JR.i64($secondPoint.getX_0() * $cos)) - $y);
                $secondY = JR.i64((JR.i64($secondPoint.getX_0() * $sin)) + (JR.i64($secondPoint.getY_0() * $cos)));
                $point = $pointFactory.createXY_2(JR.idiv(JR.i32($secondX), 10000), JR.idiv(JR.i32($secondY), 10000));
                $newBasicArrayList.add_1($point);
            } else {
                $newBasicArrayList.add_1($secondPoint);
            }
        }
        }
        $!jf_pointBasicArrayList = $newBasicArrayList;
    }
    method mirror_1($width is copy) {
        my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
        my $halfWidth = (JR.shr($width, 1));
        my $newBasicArrayList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $secondPoint = Any;
        my $newX = 0;
        my $point = Any;
        my $size = $!jf_pointBasicArrayList.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $secondPoint = $!jf_pointBasicArrayList.jf_objectArray[$index];
            if (($secondPoint.getX_0() != 1000)) {
                $newX = 0;
                if (($secondPoint.getX_0() > $halfWidth)) {
                    $newX = JR.i32($halfWidth - (JR.i32($secondPoint.getX_0() - $halfWidth)));
                } else {
                    $newX = JR.i32($halfWidth + (JR.i32($halfWidth - $secondPoint.getX_0())));
                }
                $point = $pointFactory.createXY_2($newX, $secondPoint.getY_0());
                $newBasicArrayList.add_1($point);
            } else {
                $newBasicArrayList.add_1($secondPoint);
            }
        }
        }
        $!jf_pointBasicArrayList = $newBasicArrayList;
    }
    method getMatrix_0() {
        return $!jf_pointBasicArrayList;
    }
}


JR.register('org::allbinary::graphics::pipeline::BasicGraphicsPipeline', org::allbinary::graphics::pipeline::BasicGraphicsPipeline);

