# Generated Code Do Not Modify
# package org.allbinary.animation.vector
use v6.d;
need JR;
need java::lang::Object;
my $jci_VectorCenterGenerator;

class org::allbinary::animation::vector::VectorCenterGenerator is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_minX is rw = 0;
    has $.jf_minY is rw = 0;
    has $.jf_maxX is rw = 0;
    has $.jf_maxY is rw = 0;
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;

    submethod TWEAK() { $jci_VectorCenterGenerator or org::allbinary::animation::vector::VectorCenterGenerator.jclinit; }

    method jclinit() {
        return if $jci_VectorCenterGenerator;
        $jci_VectorCenterGenerator = True;
    }

    method initFields_VectorCenterGenerator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_minX = JR.c('java::lang::Integer').jsget_MAX_VALUE;
        $!jf_minY = JR.c('java::lang::Integer').jsget_MAX_VALUE;
        $!jf_maxX = JR.c('java::lang::Integer').jsget_MIN_VALUE;
        $!jf_maxY = JR.c('java::lang::Integer').jsget_MIN_VALUE;
        $!jf_dx = 0;
        $!jf_dy = 0;
        self;
    }
    method jinit_VectorCenterGenerator_0() {
        self.jinit_Object_0();
        self.initFields_VectorCenterGenerator();
        self;
    }
    method calculate_1($hashMap is copy) {
        my $graphicItemArray = $hashMap.keySet_0().toArray_0();
        my $size = $graphicItemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = $hashMap.get_1($graphicItemArray[$index]);
            if ((JR.same($item.getName_0(), JR.c('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem').getStaticName_0()))) {
                self.getInstance_1($item.getPointsInterface_0().getPoints_0());
            }
        }
        }
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s((JR.s('minX: ') ~ JR.str($!jf_minX))) ~ JR.s(' minY: '))) ~ JR.str($!jf_minY))) ~ JR.s(' maxX: '))) ~ JR.str($!jf_maxX))) ~ JR.s(' maxY: '))) ~ JR.str($!jf_maxY)), self, $!jf_commonStrings.jf_GET_INSTANCE);
        self.setWidth_1(JR.i32($!jf_maxX - $!jf_minX));
        self.setHeight_1(JR.i32($!jf_maxY - $!jf_minY));
        my $max = self.getWidth_0();
        if ((self.getHeight_0() > $max)) {
            $max = self.getHeight_0();
        }
        my $middle = JR.idiv($max, 2);
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        my $s = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($commonLabels.jf_WIDTH_LABEL).appendint_1(self.getWidth_0()).append_1($commonLabels.jf_HEIGHT_LABEL).appendint_1(self.getHeight_0()).append_1(' max: ').appendint_1($max).append_1(' middle: ').appendint_1($middle).toString_0();
        $!jf_logUtil.putF_3($s, self, $!jf_commonStrings.jf_GET_INSTANCE);
        my $currentMiddleX = JR.i32($!jf_minX + JR.idiv(self.getWidth_0(), 2));
        my $currentMiddleY = JR.i32($!jf_minY + JR.idiv(self.getHeight_0(), 2));
        $!jf_dx = JR.i32($middle - $currentMiddleX);
        $!jf_dy = JR.i32($middle - $currentMiddleY);
    }
    method transform_1($hashMap is copy) {
        self.calculate_1($hashMap);
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(' dx: ').appendint_1($!jf_dx).append_1(' dy: ').appendint_1($!jf_dy).toString_0(), self, $!jf_commonStrings.jf_GET_INSTANCE);
        my $graphicItemArray = $hashMap.keySet_0().toArray_0();
        my $size = $graphicItemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = $hashMap.get_1($graphicItemArray[$index]);
            my $list = JR.c('org::allbinary::animation::vector::VectorCenterGenerator').translate_3($item.getPointsInterface_0().getPoints_0(), $!jf_dx, $!jf_dy);
            my $newPoints = JR.c('org::allbinary::graphics::j2me::workarea::tools::Points').new.jinit_Points_0();
            $newPoints.addPoints_1($list);
            $item.setPointsInterface_1($newPoints);
        }
        }
    }
    method getInstance_1($pointVector is copy) {
        {
            my $size = $pointVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $point = $pointVector.get_1($index);
                if (($point.getX_0() < $!jf_minX)) {
                    $!jf_minX = $point.getX_0();
                }
                if (($point.getX_0() > $!jf_maxX)) {
                    $!jf_maxX = $point.getX_0();
                }
                if (($point.getY_0() < $!jf_minY)) {
                    $!jf_minY = $point.getY_0();
                }
                if (($point.getY_0() > $!jf_maxY)) {
                    $!jf_maxY = $point.getY_0();
                }
            }
            }
            CATCH { default {
                my $jcaughtN71807 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71807, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71807;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_GET_INSTANCE, $e);
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71807);
                }
            } }
        }
    }
    method translate_3($list is copy, $x is copy, $y is copy) {
        $jci_VectorCenterGenerator or org::allbinary::animation::vector::VectorCenterGenerator.jclinit;
        my $graphicsPipe = JR.c('org::allbinary::graphics::pipeline::BasicGraphicsPipeline').new.jinit_BasicGraphicsPipeline_1($list);
        $graphicsPipe.createMatrix_0();
        $graphicsPipe.translate_2($x, $y);
        return $graphicsPipe.getMatrix_0();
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
}


JR.register('org::allbinary::animation::vector::VectorCenterGenerator', org::allbinary::animation::vector::VectorCenterGenerator);

