# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
my $jci_PointsDomUtil;
my $jsf_PointsDomUtil__instance = Any;

class org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil is java::lang::Object {
    has $.jf_LINES is rw = Any;
    has $.jf_POINTONE is rw = Any;
    has $.jf_POINTTWO is rw = Any;
    has $.jf_ROTATEDPOINTONE is rw = Any;
    has $.jf_ROTATEDPOINTTWO is rw = Any;
    has $.jf_LINE is rw = Any;

    submethod TWEAK() { $jci_PointsDomUtil or org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil.jclinit; }

    method jclinit() {
        return if $jci_PointsDomUtil;
        $jci_PointsDomUtil = True;
        $jsf_PointsDomUtil__instance = JR.c('org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil').new.jinit_PointsDomUtil_0();
    }
    method jsget_instance() is rw { $jci_PointsDomUtil or org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil.jclinit; $jsf_PointsDomUtil__instance }

    method initFields_PointsDomUtil() {
        $!jf_LINES = 'lines';
        $!jf_POINTONE = 'pointOne';
        $!jf_POINTTWO = 'pointTwo';
        $!jf_ROTATEDPOINTONE = 'rotatedPointOne';
        $!jf_ROTATEDPOINTTWO = 'rotatedPointTwo';
        $!jf_LINE = 'line';
        self;
    }

    method jinit_PointsDomUtil_0() {
        self.jinit_Object_0();
        self.initFields_PointsDomUtil();
        self;
    }
    method getInstance_0() {
        $jci_PointsDomUtil or org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil.jclinit;
        return $jsf_PointsDomUtil__instance;
    }
    method toDom_2($canvasDom is copy, $pointVector is copy) {
        my $tempPointVector = JR.c('org::allbinary::graphics::j2me::workarea::tools::PointsUtil').getInstance_0().doTransforms_3($pointVector, $canvasDom.getAngle_0(), JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($canvasDom.getDimension_0().getWidth_0(), $canvasDom.getDimension_0().getHeight_0()));
        my $document = JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel').getDocument_0();
        my $linesNode = $document.createElement_1($!jf_LINES);
        my $size2 = $tempPointVector.size_0();
        my $size = $pointVector.size_0();
        my $firstPoint = Any;
        my $rotatedFirstPoint = Any;
        my $index = 0;
        if ((($index < $size) && ($index < $size2))) {
            $rotatedFirstPoint = $tempPointVector.get_1($index);
            $firstPoint = $pointVector.get_1($index);
            JR.inc('INT', $index, 1);
        }
        while ((($index < $size) && ($index < $size2))) {
            my $lineNode = $document.createElement_1($!jf_LINE);
            my $rotatedSecondPoint = $tempPointVector.get_1($index);
            my $secondPoint = $pointVector.get_1($index);
            my $pointOneNode = self.getPointNode_2($firstPoint, $!jf_POINTONE);
            my $pointTwoNode = self.getPointNode_2($secondPoint, $!jf_POINTTWO);
            my $rotatedPointOneNode = self.getPointNode_2($rotatedFirstPoint, $!jf_ROTATEDPOINTONE);
            my $rotatedPointTwoNode = self.getPointNode_2($rotatedSecondPoint, $!jf_ROTATEDPOINTTWO);
            $lineNode.appendChild_1($pointOneNode);
            $lineNode.appendChild_1($pointTwoNode);
            $lineNode.appendChild_1($rotatedPointOneNode);
            $lineNode.appendChild_1($rotatedPointTwoNode);
            $firstPoint = $secondPoint;
            $rotatedFirstPoint = $rotatedSecondPoint;
            $linesNode.appendChild_1($lineNode);
            JR.inc('INT', $index, 1);
        }
        return $linesNode;
    }
    method getPointNode_2($point is copy, $pointName is copy) {
        my $document = JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel').getDocument_0();
        my $pointNode = $document.createElement_1($pointName);
        my $xNode = $document.createElement_1(JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_X);
        my $xTextNode = $document.createTextNode_1(JR.c('java::lang::Integer').toString_1($point.getX_0()));
        $xNode.appendChild_1($xTextNode);
        my $yNode = $document.createElement_1(JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_Y);
        my $yTextNode = $document.createTextNode_1(JR.c('java::lang::Integer').toString_1($point.getY_0()));
        $yNode.appendChild_1($yTextNode);
        $pointNode.appendChild_1($xNode);
        $pointNode.appendChild_1($yNode);
        return $pointNode;
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil', org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil);

