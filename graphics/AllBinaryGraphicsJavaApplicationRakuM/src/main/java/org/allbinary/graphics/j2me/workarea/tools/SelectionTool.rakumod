# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::j2me::workarea::tools::GraphicItemInterface;
my $jci_SelectionTool;
my $jsf_SelectionTool__NAME = 'Selection Tool';

class org::allbinary::graphics::j2me::workarea::tools::SelectionTool is java::lang::Object does org::allbinary::graphics::j2me::workarea::tools::GraphicItemInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_canvasJPanel is rw = Any;
    has $.jf_active is rw = False;
    has $.jf_controlIdDown is rw = False;
    has $.jf_rectColor is rw = Any;
    has $.jf_startPoint is rw = Any;
    has $.jf_endPoint is rw = Any;

    submethod TWEAK() { $jci_SelectionTool or org::allbinary::graphics::j2me::workarea::tools::SelectionTool.jclinit; }

    method jclinit() {
        return if $jci_SelectionTool;
        $jci_SelectionTool = True;
    }
    method jsget_NAME() is rw { $jci_SelectionTool or org::allbinary::graphics::j2me::workarea::tools::SelectionTool.jclinit; $jsf_SelectionTool__NAME }

    method initFields_SelectionTool() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_active = True;
        $!jf_rectColor = JR.c('org::allbinary::graphics::j2me::workarea::tools::Color').new.jinit_Color_1(JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_RED.intValue_0());
        $!jf_startPoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO;
        $!jf_endPoint = $!jf_startPoint;
        self;
    }
    method jinit_SelectionTool_1($canvasJPanel is copy) {
        self.jinit_Object_0();
        self.initFields_SelectionTool();
        $!jf_canvasJPanel = $canvasJPanel;
        self;
    }
    method setColor_1($color is copy) {
    }
    method getTreeNode_0() {
        return Any;
    }
    method getPointsInterface_0() {
        return Any;
    }
    method setPointsInterface_1($points is copy) {
    }
    method isValid_0() {
        return True;
    }
    method isActive_0() {
        return $!jf_active;
    }
    method deactivate_0() {
    }
    method activate_0() {
    }
    method setFulcrumPoint_1($point is copy) {
    }
    method translate_2($x is copy, $y is copy) {
    }
    method setRotate_1($theta is copy) {
    }
    method addRotate_1($theta is copy) {
    }
    method setAngle_1($angle is copy) {
    }
    method addAngle_1($angle is copy) {
    }
    method getAngle_0() {
        return 0.0e0;
    }
    method makeSelection_0() {
        my $xRect = self.getXRect_0();
        my $xRect2 = JR.arith('PLUS', JR.c('java::lang::Math').abs_1(JR.i32($!jf_endPoint.getX_0() - $!jf_startPoint.getX_0())), $xRect);
        my $yRect = self.getYRect_0();
        my $yRect2 = JR.arith('PLUS', JR.c('java::lang::Math').abs_1(JR.i32($!jf_endPoint.getY_0() - $!jf_startPoint.getY_0())), $yRect);
        my $hashMap = $!jf_canvasJPanel.getGraphicItemHashMap_0();
        my $graphicItemArray = $hashMap.keySet_0().toArray_0();
        my $size = $graphicItemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = $hashMap.get_1($graphicItemArray[$index]);
            if ((JR.same($item.getName_0(), JR.c('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem').getStaticName_0()))) {
                if (JR.c('org::allbinary::math::RectangleCollisionPointUtil').allPointsInsideCell_7($xRect, $yRect, $xRect2, $yRect2, $item.getPointsInterface_0().getPoints_0(), $!jf_canvasJPanel.getXPixelsPerWorkAreaPixel_0(), $!jf_canvasJPanel.getYPixelsPerWorkAreaPixel_0())) {
                    $item.setColor_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::Color').jsget_YELLOW);
                    $item.activate_0();
                } elsif ((!$!jf_controlIdDown)) {
                    $item.setColor_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::Color').jsget_WHITE);
                    $item.deactivate_0();
                }
            }
        }
        }
    }
    method getXRect_0() {
        my $xDiff = JR.i32($!jf_endPoint.getX_0() - $!jf_startPoint.getX_0());
        my $xRect = $!jf_startPoint.getX_0();
        if (($xDiff < 0)) {
            $xRect = $!jf_endPoint.getX_0();
        }
        return $xRect;
    }
    method getYRect_0() {
        my $yDiff = JR.i32($!jf_endPoint.getY_0() - $!jf_startPoint.getY_0());
        my $yRect = $!jf_startPoint.getY_0();
        if (($yDiff < 0)) {
            $yRect = $!jf_endPoint.getY_0();
        }
        return $yRect;
    }
    method paint_5($g is copy, $canvasAngle is copy, $dimension is copy, $x is copy, $y is copy) {
        $g.setColor_1($!jf_rectColor);
        my $xRect = self.getXRect_0();
        my $width = JR.c('java::lang::Math').abs_1(JR.i32($!jf_endPoint.getX_0() - $!jf_startPoint.getX_0()));
        my $yRect = self.getYRect_0();
        my $height = JR.c('java::lang::Math').abs_1(JR.i32($!jf_endPoint.getY_0() - $!jf_startPoint.getY_0()));
        $g.drawRect_4($xRect, $yRect, $width, $height);
    }
    method toDom_1($canvasDom is copy) {
        return Any;
    }
    method removePoint_0() {
        return Any;
    }
    method addPoint_1($point is copy) {
    }
    method getName_0() {
        return $jsf_SelectionTool__NAME;
    }
    method getStaticName_0() {
        $jci_SelectionTool or org::allbinary::graphics::j2me::workarea::tools::SelectionTool.jclinit;
        return $jsf_SelectionTool__NAME;
    }
    method mouseClicked_3($mouseEvent is copy, $xPixelsPerCell is copy, $yPixelsPerCell is copy) {
    }
    method mouseMoved_3($mouseEvent is copy, $xPixelsPerCell is copy, $yPixelsPerCell is copy) {
    }
    method mouseEntered_1($mouseEvent is copy) {
    }
    method mouseExited_1($mouseEvent is copy) {
    }
    method mousePressed_3($mouseEvent is copy, $xPixelsPerCell is copy, $yPixelsPerCell is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, JR.c('org::allbinary::graphics::j2me::workarea::tools::MouseStrings').getInstance_0().jf_MOUSE_PRESSED);
        $!jf_startPoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($mouseEvent.getX_0(), $mouseEvent.getY_0());
        $!jf_endPoint = $!jf_startPoint;
    }
    method mouseReleased_3($mouseEvent is copy, $xPixelsPerCell is copy, $yPixelsPerCell is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, JR.c('org::allbinary::graphics::j2me::workarea::tools::MouseStrings').getInstance_0().jf_MOUSE_RELEASED);
        $!jf_endPoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($mouseEvent.getX_0(), $mouseEvent.getY_0());
        $!jf_active = False;
        self.makeSelection_0();
    }
    method mouseDragged_3($mouseEvent is copy, $xPixelsPerCell is copy, $yPixelsPerCell is copy) {
        $!jf_endPoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($mouseEvent.getX_0(), $mouseEvent.getY_0());
    }
    method keyPressed_1($keyEvent is copy) {
        if ((JR.same($keyEvent.getKeyCode_0(), $keyEvent.jf_VK_CONTROL))) {
            $!jf_controlIdDown = True;
        }
    }
    method keyReleased_1($keyEvent is copy) {
        if ((JR.same($keyEvent.getKeyCode_0(), $keyEvent.jf_VK_CONTROL))) {
            $!jf_controlIdDown = False;
        }
    }
    method keyTyped_1($keyEvent is copy) {
    }
    method duplicate_0() {
        return Any;
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::SelectionTool', org::allbinary::graphics::j2me::workarea::tools::SelectionTool);

