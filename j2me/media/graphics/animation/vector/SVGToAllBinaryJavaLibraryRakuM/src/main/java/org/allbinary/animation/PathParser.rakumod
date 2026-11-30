# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_PathParser;

class org::allbinary::animation::PathParser is java::lang::Object {

    submethod TWEAK() { $jci_PathParser or org::allbinary::animation::PathParser.jclinit; }

    method jclinit() {
        return if $jci_PathParser;
        $jci_PathParser = True;
    }

    method initFields_PathParser() {
        self;
    }

    method jinit_PathParser_0() {
        self.jinit_Object_0();
        self.initFields_PathParser();
        self;
    }
    method tokenize_1($d is copy) {
        $jci_PathParser or org::allbinary::animation::PathParser.jclinit;
        my $tokens = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $sb = JR.c('java::lang::StringBuffer').new.jinit_StringBuffer_0();
        {
            my $i = 0;
            loop (; ($i < $d.length_0()); JR.inc('INT', $i, 1)) {
            my $c = $d.charAt_1($i);
            if (((((($c == 32) || ($c == 44)) || ($c == 9)) || ($c == 10)) || ($c == 13))) {
                if (($sb.length_0() > 0)) {
                    $tokens.add_1($sb.toString_0());
                    $sb.setLength_1(0);
                }
            } elsif ((((((((((($c == 77) || ($c == 109)) || ($c == 76)) || ($c == 108)) || ($c == 86)) || ($c == 118)) || ($c == 67)) || ($c == 99)) || ($c == 90)) || ($c == 122))) {
                if (($sb.length_0() > 0)) {
                    $tokens.add_1($sb.toString_0());
                    $sb.setLength_1(0);
                }
                $tokens.add_1(JR.c('java::lang::String').valueOf_1($c));
            } else {
                $sb.append_1($c);
            }
        }
        }
        if (($sb.length_0() > 0)) {
            $tokens.add_1($sb.toString_0());
        }
        my $res = JR.newArray($tokens.size_0(), Any);
        $tokens.toArrayType_1($res);
        return $res;
    }
    method parsePath_4($d is copy, $outX is copy, $outY is copy, $maxPoints is copy) {
        $jci_PathParser or org::allbinary::animation::PathParser.jclinit;
        my $tokens = self.tokenize_1($d);
        my $count = [0,];
        my $fixedPoint = JR.c('org::allbinary::animation::FixedPoint').getInstance_0();
        my $curX = 0;
        my $curY = 0;
        my $startX = 0;
        my $startY = 0;
        my $idx = 0;
        while (($idx < $tokens.elems)) {
            my $tok = $tokens[JR.postInc('INT', $idx, 1)];
            my $cmd = $tok.charAt_1(0);
            if ((($cmd == 77) || ($cmd == 109))) {
                my $x = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                my $y = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                if (($cmd == 109)) {
                    $x = JR.i32($x + $curX);
                    $y = JR.i32($y + $curY);
                }
                $curX = $x;
                $curY = $y;
                $startX = $x;
                $startY = $y;
                $outX[$count[0]] = $curX;
                $outY[$count[0]] = $curY;
                JR.inc('INT', $count[0], 1);
            } elsif ((($cmd == 76) || ($cmd == 108))) {
                my $x = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                my $y = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                if (($cmd == 108)) {
                    $x = JR.i32($x + $curX);
                    $y = JR.i32($y + $curY);
                }
                $curX = $x;
                $curY = $y;
                $outX[$count[0]] = $curX;
                $outY[$count[0]] = $curY;
                JR.inc('INT', $count[0], 1);
            } elsif ((($cmd == 86) || ($cmd == 118))) {
                my $y = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                if (($cmd == 118)) {
                    $y = JR.i32($y + $curY);
                }
                $curY = $y;
                $outX[$count[0]] = $curX;
                $outY[$count[0]] = $curY;
                JR.inc('INT', $count[0], 1);
            } elsif ((($cmd == 67) || ($cmd == 99))) {
                my $x1 = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                my $y1 = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                my $x2 = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                my $y2 = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                my $x3 = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                my $y3 = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                if (($cmd == 99)) {
                    $x1 = JR.i32($x1 + $curX);
                    $y1 = JR.i32($y1 + $curY);
                    $x2 = JR.i32($x2 + $curX);
                    $y2 = JR.i32($y2 + $curY);
                    $x3 = JR.i32($x3 + $curX);
                    $y3 = JR.i32($y3 + $curY);
                }
                JR.c('org::allbinary::animation::PGUtil').getInstance_0().flattenCubicBezier_12($curX, $curY, $x1, $y1, $x2, $y2, $x3, $y3, $outX, $outY, $count, $maxPoints);
                $curX = $x3;
                $curY = $y3;
            } elsif ((($cmd == 90) || ($cmd == 122))) {
                $curX = $startX;
                $curY = $startY;
                $outX[$count[0]] = $curX;
                $outY[$count[0]] = $curY;
                JR.inc('INT', $count[0], 1);
            }
            while ((($idx < $tokens.elems) && (!self.isCommand_1($tokens[$idx])))) {
                if ((((($cmd == 77) || ($cmd == 109)) || ($cmd == 76)) || ($cmd == 108))) {
                    my $x = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                    my $y = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                    if ((($cmd == 109) || ($cmd == 108))) {
                        $x = JR.i32($x + $curX);
                        $y = JR.i32($y + $curY);
                    }
                    $curX = $x;
                    $curY = $y;
                    $outX[$count[0]] = $curX;
                    $outY[$count[0]] = $curY;
                    JR.inc('INT', $count[0], 1);
                } elsif ((($cmd == 86) || ($cmd == 118))) {
                    my $y = $fixedPoint.toFixed_1(JR.c('java::lang::Double').parseDouble_1($tokens[JR.postInc('INT', $idx, 1)]));
                    if (($cmd == 118)) {
                        $y = JR.i32($y + $curY);
                    }
                    $curY = $y;
                    $outX[$count[0]] = $curX;
                    $outY[$count[0]] = $curY;
                    JR.inc('INT', $count[0], 1);
                }
            }
        }
        return $count[0];
    }
    method isCommand_1($tok is copy) {
        $jci_PathParser or org::allbinary::animation::PathParser.jclinit;
        my $c = $tok.charAt_1(0);
        return ('MmLlVvCcZz'.indexOf_1($c) >= 0);
    }
}


JR.register('org::allbinary::animation::PathParser', org::allbinary::animation::PathParser);

