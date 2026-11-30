# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::j2me::workarea::tools::GraphicItemInterface;
my $jci_LinesGraphicItem;
my $jsf_LinesGraphicItem__RECT = 'rect';
my $jsf_LinesGraphicItem__ARC = 'arc';
my $jsf_LinesGraphicItem__STRING = 'string';
my $jsf_LinesGraphicItem__CHAR = 'char';
my $jsf_LinesGraphicItem__IMAGE = 'image';
my $jsf_LinesGraphicItem__item = 0;
my $jsf_LinesGraphicItem__NAME = 'Line Tool';

class org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem is java::lang::Object does org::allbinary::graphics::j2me::workarea::tools::GraphicItemInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_gameInputStrings is rw = Any;
    has $.jf_treeNode is rw = Any;
    has $.jf_pointTreeNodeVector is rw = Any;
    has $.jf_currentMousePoint is rw = Any;
    has $.jf_fulcrumPoint is rw = Any;
    has $.jf_active is rw = False;
    has $.jf_theta is rw = 0e0;
    has $.jf_color is rw = Any;
    has $.jf_points is rw = Any;

    submethod TWEAK() { $jci_LinesGraphicItem or org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem.jclinit; }

    method jclinit() {
        return if $jci_LinesGraphicItem;
        $jci_LinesGraphicItem = True;
    }
    method jsget_RECT() is rw { $jci_LinesGraphicItem or org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem.jclinit; $jsf_LinesGraphicItem__RECT }
    method jsget_ARC() is rw { $jci_LinesGraphicItem or org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem.jclinit; $jsf_LinesGraphicItem__ARC }
    method jsget_STRING() is rw { $jci_LinesGraphicItem or org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem.jclinit; $jsf_LinesGraphicItem__STRING }
    method jsget_CHAR() is rw { $jci_LinesGraphicItem or org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem.jclinit; $jsf_LinesGraphicItem__CHAR }
    method jsget_IMAGE() is rw { $jci_LinesGraphicItem or org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem.jclinit; $jsf_LinesGraphicItem__IMAGE }
    method jsget_item() is rw { $jci_LinesGraphicItem or org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem.jclinit; $jsf_LinesGraphicItem__item }
    method jsget_NAME() is rw { $jci_LinesGraphicItem or org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem.jclinit; $jsf_LinesGraphicItem__NAME }

    method initFields_LinesGraphicItem() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_gameInputStrings = JR.c('org::allbinary::game::input::GameInputStrings').getInstance_0();
        $!jf_active = False;
        $!jf_theta = 0.0e0;
        $!jf_color = JR.c('org::allbinary::graphics::j2me::workarea::tools::Color').new.jinit_Color_1(JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE.intValue_0());
        self;
    }
    method jinit_LinesGraphicItem_0() {
        self.jinit_Object_0();
        self.initFields_LinesGraphicItem();
        $!jf_points = JR.c('org::allbinary::graphics::j2me::workarea::tools::Points').new.jinit_Points_0();
        {
            self.init_0();
            $!jf_active = True;
            CATCH { default {
                my $jcaughtN77273 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77273, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77273;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CONSTRUCTOR, $e);
                } else {
                    JR.throw($jcaughtN77273);
                }
            } }
        }
        self;
    }
    method jinit_LinesGraphicItem_1($linesNode is copy) {
        self.jinit_Object_0();
        self.initFields_LinesGraphicItem();
        $!jf_points = JR.c('org::allbinary::graphics::j2me::workarea::tools::Points').new.jinit_Points_0();
        self.init_0();
        $!jf_active = False;
        my $lineNodes = JR.c('org::allbinary::dom::DomHelper').getInstance_0().getWithoutTextNodes_1($linesNode.getChildNodes_0());
        my $numberOfLines = $lineNodes.size_0();
        {
            my $index = 0;
            loop (; ($index < $numberOfLines); JR.inc('INT', $index, 1)) {
            my $lineNode = $lineNodes.get_1($index);
            my $pointNodes = JR.c('org::allbinary::dom::DomHelper').getInstance_0().getWithoutTextNodes_1($lineNode.getChildNodes_0());
            my $pointOneNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2(JR.c('org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil').getInstance_0().jf_POINTONE, $pointNodes);
            self.addPoint_1($pointOneNode.getChildNodes_0());
            if (($index == JR.i32($numberOfLines - 1))) {
                my $pointTwoNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2(JR.c('org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil').getInstance_0().jf_POINTTWO, $pointNodes);
                self.addPoint_1($pointTwoNode.getChildNodes_0());
            }
        }
        }
        if (($numberOfLines == 0)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Lines node does not contain a line'));
        }
        self;
    }
    method init_0() {
        $!jf_treeNode = JR.c('javax::swing::tree::DefaultMutableTreeNode').new.jinit_DefaultMutableTreeNode_1((JR.s(JR.c('org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil').getInstance_0().jf_LINES) ~ JR.str($jsf_LinesGraphicItem__item)));
        JR.inc('INT', $jsf_LinesGraphicItem__item, 1);
        $!jf_points.init_0();
        $!jf_pointTreeNodeVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_fulcrumPoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2(0, 0);
    }
    method translate_2($x is copy, $y is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1((JR.s('Translating: ') ~ JR.str($!jf_points.getPoints_0())));
        my $basicGraphicsPipeline = JR.c('org::allbinary::graphics::pipeline::BasicGraphicsPipeline').new.jinit_BasicGraphicsPipeline_1($!jf_points.getPoints_0());
        $basicGraphicsPipeline.translate_2($x, $y);
        $!jf_points = JR.c('org::allbinary::graphics::j2me::workarea::tools::Points').new.jinit_Points_0();
        $!jf_points.addPoints_1($basicGraphicsPipeline.getMatrix_0());
    }
    method setRotate_1($theta is copy) {
        while (($theta > (2.0e0 * JR.c('java::lang::Math').jsget_PI))) {
            $theta = ($theta - (2.0e0 * JR.c('java::lang::Math').jsget_PI));
        }
        while (($theta < 0.0e0)) {
            $theta = ($theta + (2.0e0 * JR.c('java::lang::Math').jsget_PI));
        }
        $!jf_theta = $theta;
    }
    method addRotate_1($theta is copy) {
        self.setRotate_1(($!jf_theta + $theta));
    }
    method setAngle_1($angle is copy) {
        self.setRotate_1(JR.c('java::lang::Math').toRadians_1($angle));
    }
    method addAngle_1($angle is copy) {
        self.setRotate_1(($!jf_theta + JR.c('java::lang::Math').toRadians_1($angle)));
    }
    method getTreeNode_0() {
        return $!jf_treeNode;
    }
    method getName_0() {
        return $jsf_LinesGraphicItem__NAME;
    }
    method getStaticName_0() {
        $jci_LinesGraphicItem or org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem.jclinit;
        return $jsf_LinesGraphicItem__NAME;
    }
    multi method addPoint_1($pointNodes is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::NodeList')) }) {
        my $list = JR.c('org::allbinary::dom::DomHelper').getInstance_0().getWithoutTextNodes_1($pointNodes);
        my $xNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2(JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_X, $list);
        my $xTextNode = $xNode.getFirstChild_0();
        my $xInteger = $xTextNode.getNodeValue_0();
        my $yNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2(JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_Y, $list);
        my $yTextNode = $yNode.getFirstChild_0();
        my $yInteger = $yTextNode.getNodeValue_0();
        my $point = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($xInteger.intValue_0(), $yInteger.intValue_0());
        self.addPoint_1($point);
    }
    multi method addPoint_1($point is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::graphics::GPoint')) }) {
        $!jf_points.getPoints_0().add_1($point);
        $!jf_logUtil.putF_3($point.toString_0(), self, 'addPoint');
        $!jf_pointTreeNodeVector.add_1(JR.c('javax::swing::tree::DefaultMutableTreeNode').new.jinit_DefaultMutableTreeNode_1($point.toString_0()));
        $!jf_treeNode.add_1($!jf_pointTreeNodeVector.get_1(JR.i32($!jf_pointTreeNodeVector.size_0() - 1)));
    }
    method removePoint_0() {
        my $point = Any;
        if (($!jf_points.getSize_0() > 0)) {
            my $lastPoint = JR.i32($!jf_points.getSize_0() - 1);
            $point = $!jf_points.getPoints_0().removeAt_1($lastPoint);
            my $index = JR.i32($!jf_pointTreeNodeVector.size_0() - 1);
            if (($index > 0)) {
                $!jf_treeNode.remove_1($!jf_pointTreeNodeVector.get_1($index));
                $!jf_pointTreeNodeVector.remove_1($index);
            }
        }
        return $point;
    }
    method isActive_0() {
        return $!jf_active;
    }
    method deactivate_0() {
        $!jf_active = False;
    }
    method activate_0() {
        $!jf_active = True;
    }
    method duplicatePoints_1($list is copy) {
        my $size = $list.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $point = $list.get_1($index);
            if ((($point).defined)) {
                $!jf_points.getPoints_0().add_1(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($point.getX_0(), $point.getY_0()));
                $!jf_pointTreeNodeVector.add_1(JR.c('javax::swing::tree::DefaultMutableTreeNode').new.jinit_DefaultMutableTreeNode_1($point.toString_0()));
                $!jf_treeNode.add_1($!jf_pointTreeNodeVector.get_1(JR.i32($!jf_pointTreeNodeVector.size_0() - 1)));
            }
        }
        }
    }
    method duplicate_0() {
        my $linesGraphicItem = JR.c('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem').new.jinit_LinesGraphicItem_0();
        $linesGraphicItem.duplicatePoints_1($!jf_points.getPoints_0());
        $linesGraphicItem.deactivate_0();
        return $linesGraphicItem;
    }
    method getAngle_0() {
        return JR.c('java::lang::Math').toDegrees_1($!jf_theta);
    }
    method setFulcrumPoint_1($point is copy) {
        $!jf_fulcrumPoint = $point;
    }
    method paint_5($g is copy, $canvasAngle is copy, $dimension is copy, $x is copy, $y is copy) {
        {
            my $graphics = $g;
            $graphics.setColor_1(self.getColor_0());
            $graphics.setStroke_1(JR.c('org::allbinary::graphics::j2me::workarea::tools::BasicStroke').new.jinit_BasicStroke_1($x));
            if ((self.isActive_0() && (($!jf_currentMousePoint).defined))) {
                $!jf_points.getPoints_0().add_1($!jf_currentMousePoint);
            }
            my $tempPointVector = JR.c('org::allbinary::graphics::j2me::workarea::tools::PointsUtil').getInstance_0().doTransforms_3($!jf_points.getPoints_0(), $canvasAngle, JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($dimension.getWidth_0(), $dimension.getHeight_0()));
            if ((self.isActive_0() && (($!jf_currentMousePoint).defined))) {
                $!jf_currentMousePoint = $!jf_points.getPoints_0().removeAt_1(JR.i32($!jf_points.getSize_0() - 1));
            }
            my $size = $tempPointVector.size_0();
            my $firstPoint = Any;
            if (($size > 0)) {
                $firstPoint = $tempPointVector.get_1(0);
            }
            {
                my $index = 1;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $secondPoint = $tempPointVector.get_1($index);
                $graphics.drawLine_4(JR.i32((JR.i32($firstPoint.getX_0() * $x)) - (JR.idiv($x, 4))), JR.i32((JR.i32($firstPoint.getY_0() * $y)) - (JR.idiv($y, 4))), JR.i32((JR.i32($secondPoint.getX_0() * $x)) - (JR.idiv($x, 4))), JR.i32((JR.i32($secondPoint.getY_0() * $y)) - (JR.idiv($y, 4))));
                $firstPoint = $secondPoint;
            }
            }
            CATCH { default {
                my $jcaughtN81717 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81717, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81717;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'mouseMoved', $e);
                } else {
                    JR.throw($jcaughtN81717);
                }
            } }
        }
    }
    method toDom_1($canvasDom is copy) {
        return JR.c('org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil').getInstance_0().toDom_2($canvasDom, $!jf_points.getPoints_0());
    }
    method isValid_0() {
        return $!jf_points.isValid_0();
    }
    method getPointsInterface_0() {
        return $!jf_points;
    }
    method setPointsInterface_1($points is copy) {
        $!jf_points = $points;
    }
    method getColor_0() {
        return $!jf_color;
    }
    method setColor_1($color is copy) {
        $!jf_color = $color;
    }
    method mouseClicked_3($mouseEvent is copy, $x is copy, $y is copy) {
        {
            my $mousePoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($mouseEvent.getPoint_0().jf_x, $mouseEvent.getPoint_0().jf_y);
            if ((JR.same((JR.bitop('BINARY_AND', $mouseEvent.getModifiers_0(), $mouseEvent.jf_BUTTON1_MASK)), $mouseEvent.jf_BUTTON1_MASK))) {
                my $point = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2(JR.idiv($mousePoint.getX_0(), $x), JR.idiv($mousePoint.getY_0(), $y));
                JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1((JR.s('Line Point Added: ') ~ JR.s($point.toString_0())));
                self.addPoint_1($point);
            } elsif ((JR.same((JR.bitop('BINARY_AND', $mouseEvent.getModifiers_0(), $mouseEvent.jf_BUTTON3_MASK)), $mouseEvent.jf_BUTTON3_MASK))) {
                JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1('Line Point Removed');
                self.removePoint_0();
            }
            $!jf_currentMousePoint = $mousePoint;
            CATCH { default {
                my $jcaughtN83392 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83392, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83392;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'mouseMoved', $e);
                } else {
                    JR.throw($jcaughtN83392);
                }
            } }
        }
    }
    method mouseEntered_1($mouseEvent is copy) {
    }
    method mouseExited_1($mouseEvent is copy) {
    }
    method mousePressed_3($mouseEvent is copy, $xPixelsPerCell is copy, $yPixelsPerCell is copy) {
    }
    method mouseReleased_3($mouseEvent is copy, $xPixelsPerCell is copy, $yPixelsPerCell is copy) {
    }
    method mouseDragged_3($mouseEvent is copy, $xPixelsPerCell is copy, $yPixelsPerCell is copy) {
    }
    method mouseMoved_3($mouseEvent is copy, $x is copy, $y is copy) {
        {
            my $mousePoint = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($mouseEvent.getPoint_0().jf_x, $mouseEvent.getPoint_0().jf_y);
            my $point = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2(JR.idiv($mousePoint.getX_0(), $x), JR.idiv($mousePoint.getY_0(), $y));
            $!jf_currentMousePoint = $point;
            CATCH { default {
                my $jcaughtN84372 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84372, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84372;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'mouseMoved', $e);
                } else {
                    JR.throw($jcaughtN84372);
                }
            } }
        }
    }
    method keyPressed_1($keyEvent is copy) {
        {
            my $keyCode = $keyEvent.getKeyCode_0();
            if ((JR.same($keyCode, $keyEvent.jf_VK_ESCAPE))) {
                JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1('Deactivated');
                self.deactivate_0();
            } elsif ((JR.same($keyCode, $keyEvent.jf_VK_UP))) {
                self.translate_2(0, JR.i32(-1));
            } elsif ((JR.same($keyCode, $keyEvent.jf_VK_DOWN))) {
                self.translate_2(0, 1);
            } elsif ((JR.same($keyCode, $keyEvent.jf_VK_LEFT))) {
                self.translate_2(JR.i32(-1), 0);
            } elsif ((JR.same($keyCode, $keyEvent.jf_VK_RIGHT))) {
                self.translate_2(1, 0);
            }
            CATCH { default {
                my $jcaughtN84787 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84787, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84787;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_gameInputStrings.jf_KEY_PRESSED, $e);
                } else {
                    JR.throw($jcaughtN84787);
                }
            } }
        }
    }
    method keyReleased_1($keyEvent is copy) {
    }
    method keyTyped_1($keyEvent is copy) {
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem', org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem);

