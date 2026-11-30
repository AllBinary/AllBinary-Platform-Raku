# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_PolygonRasterizer;
my $jsf_PolygonRasterizer__instance = Any;

class org::allbinary::animation::PolygonRasterizer is java::lang::Object {

    submethod TWEAK() { $jci_PolygonRasterizer or org::allbinary::animation::PolygonRasterizer.jclinit; }

    method jclinit() {
        return if $jci_PolygonRasterizer;
        $jci_PolygonRasterizer = True;
        $jsf_PolygonRasterizer__instance = JR.c('org::allbinary::animation::PolygonRasterizer').new.jinit_PolygonRasterizer_0();
    }
    method jsget_instance() is rw { $jci_PolygonRasterizer or org::allbinary::animation::PolygonRasterizer.jclinit; $jsf_PolygonRasterizer__instance }

    method initFields_PolygonRasterizer() {
        self;
    }

    method jinit_PolygonRasterizer_0() {
        self.jinit_Object_0();
        self.initFields_PolygonRasterizer();
        self;
    }
    method getInstance_0() {
        $jci_PolygonRasterizer or org::allbinary::animation::PolygonRasterizer.jclinit;
        return $jsf_PolygonRasterizer__instance;
    }
    method getPixelBuffer_6($svgPath is copy, $pathX is copy, $pathY is copy, $pixelBuffer is copy, $width is copy, $height is copy) {
        my $pointCount = JR.c('org::allbinary::animation::PathParser').parsePath_4($svgPath, $pathX, $pathY, $pathX.elems);
        {
            my $i = 0;
            loop (; ($i < $pixelBuffer.elems); JR.inc('INT', $i, 1)) {
            $pixelBuffer[$i] = JR.i32(0xFFFFFFFF);
        }
        }
        JR.c('org::allbinary::animation::PolygonRasterizer').getInstance_0().fillPolygon_7($pathX, $pathY, $pointCount, $pixelBuffer, $width, $height, JR.i32(0xFFFF00FF));
        return $pixelBuffer;
    }
    method fillPolygon_7($polyX is copy, $polyY is copy, $numPoints is copy, $buffer is copy, $width is copy, $height is copy, $colorRGB is copy) {
        if (($numPoints < 3)) {
            return;
        }
        my $fixedPoint = JR.c('org::allbinary::animation::FixedPoint').getInstance_0();
        my $x = JR.newArray($numPoints, 0);
        my $y = JR.newArray($numPoints, 0);
        my $minY = $height;
        my $maxY = 0;
        {
            my $i = 0;
            loop (; ($i < $numPoints); JR.inc('INT', $i, 1)) {
            $x[$i] = $fixedPoint.toInt_1($polyX[$i]);
            $y[$i] = $fixedPoint.toInt_1($polyY[$i]);
            if (($y[$i] < $minY)) {
                $minY = $y[$i];
            }
            if (($y[$i] > $maxY)) {
                $maxY = $y[$i];
            }
        }
        }
        if (($minY < 0)) {
            $minY = 0;
        }
        if (($maxY >= $height)) {
            $maxY = JR.i32($height - 1);
        }
        my $scanlineX = JR.newArray($numPoints, 0);
        {
            my $scanY = $minY;
            loop (; ($scanY <= $maxY); JR.inc('INT', $scanY, 1)) {
            my $intersectCount = 0;
            {
                my $i = 0;
                loop (; ($i < $numPoints); JR.inc('INT', $i, 1)) {
                my $next = JR.irem((JR.i32($i + 1)), $numPoints);
                my $x1 = $x[$i];
                my $y1 = $y[$i];
                my $x2 = $x[$next];
                my $y2 = $y[$next];
                if ((((($y1 < $scanY) && ($y2 >= $scanY))) || ((($y2 < $scanY) && ($y1 >= $scanY))))) {
                    if (($y2 != $y1)) {
                        my $interX = JR.i32($x1 + JR.idiv(JR.i32((JR.i32($scanY - $y1)) * (JR.i32($x2 - $x1))), (JR.i32($y2 - $y1))));
                        $scanlineX[JR.postInc('INT', $intersectCount, 1)] = $interX;
                    }
                }
            }
            }
            {
                my $i = 0;
                loop (; ($i < JR.i32($intersectCount - 1)); JR.inc('INT', $i, 1)) {
                {
                    my $j = JR.i32($i + 1);
                    loop (; ($j < $intersectCount); JR.inc('INT', $j, 1)) {
                    if (($scanlineX[$i] > $scanlineX[$j])) {
                        my $temp = $scanlineX[$i];
                        $scanlineX[$i] = $scanlineX[$j];
                        $scanlineX[$j] = $temp;
                    }
                }
                }
            }
            }
            {
                my $i = 0;
                loop (; ($i < $intersectCount); $i = JR.i32($i + 2)) {
                if ((JR.i32($i + 1) >= $intersectCount)) {
                    last;
                }
                my $startX = $scanlineX[$i];
                my $endX = $scanlineX[JR.i32($i + 1)];
                if (($startX < 0)) {
                    $startX = 0;
                }
                if (($endX >= $width)) {
                    $endX = JR.i32($width - 1);
                }
                my $rowOffset = JR.i32($scanY * $width);
                {
                    my $pixelX = $startX;
                    loop (; ($pixelX <= $endX); JR.inc('INT', $pixelX, 1)) {
                    $buffer[JR.i32($rowOffset + $pixelX)] = $colorRGB;
                }
                }
            }
            }
        }
        }
    }
    method main_1($args is copy) {
        my $width = 100;
        my $height = 100;
        my $pathX = JR.newArray(200, 0);
        my $pathY = JR.newArray(200, 0);
        my $pixelBuffer = JR.newArray(JR.i32($width * $height), 0);
        my $svgPath = 'M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z';
        JR.c('org::allbinary::animation::PolygonRasterizer').getInstance_0().getPixelBuffer_6($svgPath, $pathX, $pathY, $pixelBuffer, $width, $height);
    }
}


JR.register('org::allbinary::animation::PolygonRasterizer', org::allbinary::animation::PolygonRasterizer);

