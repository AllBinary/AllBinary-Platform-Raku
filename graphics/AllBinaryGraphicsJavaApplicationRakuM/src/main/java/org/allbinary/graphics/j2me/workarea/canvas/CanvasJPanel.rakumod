# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas
use v6.d;
need JR;
need java::lang::Object;
need javax::swing::JPanel;
need java::awt::event::MouseListener;
need java::awt::event::MouseMotionListener;
need java::awt::event::KeyListener;
need org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventListener;
my $jci_CanvasJPanel;
my $jsf_CanvasJPanel__frame = 0;
my $jsf_CanvasJPanel__gridColor = Any;
my $jsf_CanvasJPanel__backgroundColor = Any;

class org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel is javax::swing::JPanel does java::awt::event::MouseListener does java::awt::event::MouseMotionListener does java::awt::event::KeyListener does org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventListener {
    has $.jf_logUtil is rw = Any;
    has $.jf_guiLog is rw = Any;
    has $.jf_gameInputStrings is rw = Any;
    has $.jf_selectedTool is rw = Any;
    has $.jf_graphicItemHashMap is rw = Any;
    has $.jf_canvasDimension is rw = Any;
    has $.jf_angle is rw = 0e0;
    has $.jf_canvasTreeNode is rw = Any;
    has $.jf_frameLabel is rw = Any;
    has $.jf_workAreaJTreeJPanel is rw = Any;
    has $.jf_grid is rw = Any;

    submethod TWEAK() { $jci_CanvasJPanel or org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel.jclinit; }

    method jclinit() {
        return if $jci_CanvasJPanel;
        $jci_CanvasJPanel = True;
        javax::swing::JPanel.jclinit;
        $jsf_CanvasJPanel__gridColor = JR.c('org::allbinary::graphics::j2me::workarea::canvas::Color').new.jinit_Color_1(JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_WHITE.intValue_0());
        $jsf_CanvasJPanel__backgroundColor = JR.c('org::allbinary::graphics::j2me::workarea::canvas::Color').new.jinit_Color_1(JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_CLEAR_COLOR.intValue_0());
    }
    method jsget_frame() is rw { $jci_CanvasJPanel or org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel.jclinit; $jsf_CanvasJPanel__frame }
    method jsget_gridColor() is rw { $jci_CanvasJPanel or org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel.jclinit; $jsf_CanvasJPanel__gridColor }
    method jsget_backgroundColor() is rw { $jci_CanvasJPanel or org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel.jclinit; $jsf_CanvasJPanel__backgroundColor }

    method initFields_CanvasJPanel() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_guiLog = JR.c('org::allbinary::logic::communication::log::GuiLog').getInstance_0();
        $!jf_gameInputStrings = JR.c('org::allbinary::game::input::GameInputStrings').getInstance_0();
        $!jf_selectedTool = Any;
        $!jf_angle = 0.0e0;
        self;
    }
    method jinit_CanvasJPanel_4($workAreaJTreeJPanel is copy, $dimension is copy, $x is copy, $y is copy) {
        self.jinit_JPanel_0();
        self.initFields_CanvasJPanel();
        $!jf_grid = JR.c('org::allbinary::graphics::j2me::workarea::canvas::Grid').new.jinit_Grid_0();
        {
            $!jf_workAreaJTreeJPanel = $workAreaJTreeJPanel;
            self.initComponents_0();
            self.initMyComponents_0();
            self.setSize_1($dimension);
            self.setCanvasSize_2($x, $y);
            CATCH { default {
                my $jcaughtN79474 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79474, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79474;
            if (JR.c('org::allbinary::log::LOGGING').contains_1(JR.c('org::allbinary::log::LOGGING').jsget_GRAPHICSCREATION)) {
                $!jf_guiLog.put_4('Constructor Error', self, 'contructor', $e);
            }
                } else {
                    JR.throw($jcaughtN79474);
                }
            } }
        }
        self;
    }
    method jinit_CanvasJPanel_3($workAreaJTreeJPanel is copy, $dimension is copy, $canvasDom is copy) {
        self.jinit_JPanel_0();
        self.initFields_CanvasJPanel();
        $!jf_grid = JR.c('org::allbinary::graphics::j2me::workarea::canvas::Grid').new.jinit_Grid_1($canvasDom.getGrid_0());
        {
            $!jf_workAreaJTreeJPanel = $workAreaJTreeJPanel;
            self.initComponents_0();
            self.initMyComponents_0();
            self.setSize_1($dimension);
            self.setCanvasSize_2($canvasDom.getDimension_0().getWidth_0(), $canvasDom.getDimension_0().getHeight_0());
            $!jf_graphicItemHashMap = $canvasDom.getGraphicItemHashMap_0();
            my $graphicItemArray = $!jf_graphicItemHashMap.keySet_0().toArray_0();
            my $size = $graphicItemArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $graphicItemTreeNode = $graphicItemArray[$index];
                $!jf_canvasTreeNode.add_1($graphicItemTreeNode);
            }
            }
            self.repaint_0();
            self.setAngle_1($canvasDom.getAngle_0());
            $!jf_workAreaJTreeJPanel.updateTree_0();
            $!jf_workAreaJTreeJPanel.expand_0();
            $!jf_workAreaJTreeJPanel.repaint_0();
            CATCH { default {
                my $jcaughtN79861 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79861, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79861;
            if (JR.c('org::allbinary::log::LOGGING').contains_1(JR.c('org::allbinary::log::LOGGING').jsget_GRAPHICSCREATION)) {
                $!jf_guiLog.put_4('Constructor Error', self, 'contructor', $e);
            }
                } else {
                    JR.throw($jcaughtN79861);
                }
            } }
        }
        self;
    }
    method initMyComponents_0() {
        $!jf_frameLabel = JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel').new.jinit_CanvasTreeLabel_1((JR.s('FrameLabel') ~ JR.s($jsf_CanvasJPanel__frame.toString_0())));
        $!jf_canvasTreeNode = JR.c('javax::swing::tree::DefaultMutableTreeNode').new.jinit_DefaultMutableTreeNode_1($!jf_frameLabel);
        JR.inc('INT', $jsf_CanvasJPanel__frame, 1);
        $!jf_workAreaJTreeJPanel.add_1(self.getTreeNode_0());
        $!jf_graphicItemHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $!jf_grid.jf_grid = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2(0, 0);
        self.setCanvasDimension_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension').new.jinit_IntegerDimension_2(0, 0));
        $!jf_selectedTool = Any;
        self.addKeyListener_1(self);
        self.addMouseListener_1(self);
        self.addMouseMotionListener_1(self);
        JR.c('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService').addListener_1(self);
    }
    method getTreeNode_0() {
        return $!jf_canvasTreeNode;
    }
    method initComponents_0() {
        self.setLayout_1(JR.c('java::awt::GridLayout').new.jinit_GridLayout_2(1, 1));
    }
    method setCanvasSize_2($x is copy, $y is copy) {
        $!jf_grid.jf_isGridPossible = True;
        if (($x <= 0)) {
            $!jf_grid.jf_isGridPossible = False;
            JR.throw(JR.c('org::allbinary::graphics::j2me::GraphicsException').new.jinit_GraphicsException_3((JR.s('X Size Error: ') ~ JR.str($x)), self, 'setWorkAreaSize'));
        }
        if (($y <= 0)) {
            $!jf_grid.jf_isGridPossible = False;
            JR.throw(JR.c('org::allbinary::graphics::j2me::GraphicsException').new.jinit_GraphicsException_3((JR.s('Y Size Error: ') ~ JR.str($y)), self, 'setWorkAreaSize'));
        }
        if (($x > self.getWidth_0())) {
            $!jf_grid.jf_isGridPossible = False;
        }
        if (($y > self.getHeight_0())) {
            $!jf_grid.jf_isGridPossible = False;
        }
        self.setCanvasDimension_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension').new.jinit_IntegerDimension_2($x, $y));
        $!jf_grid.jf_isChanged = True;
    }
    method setGrid_1($point is copy) {
        self.setGrid_2($point.getX_0(), $point.getY_0());
    }
    method setGrid_2($xSize is copy, $ySize is copy) {
        {
            if ((($xSize >= JR.idiv(self.getCanvasDimension_0().getWidth_0(), 2)) || ($xSize < 1))) {
                JR.throw(JR.c('org::allbinary::graphics::j2me::GraphicsException').new.jinit_GraphicsException_3((JR.s((JR.s((JR.s('X Size Error: ') ~ JR.str($xSize))) ~ JR.s(' WorkArea X: '))) ~ JR.str(self.getCanvasDimension_0().getWidth_0())), self, 'setGrid'));
            }
            if ((($ySize >= JR.idiv(self.getCanvasDimension_0().getHeight_0(), 2)) || ($ySize < 1))) {
                JR.throw(JR.c('org::allbinary::graphics::j2me::GraphicsException').new.jinit_GraphicsException_3((JR.s((JR.s((JR.s('Y Size Error') ~ JR.str($ySize))) ~ JR.s(' WorkArea Y: '))) ~ JR.str(self.getCanvasDimension_0().getHeight_0())), self, 'setGrid'));
            }
            $!jf_grid.jf_grid = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($xSize, $ySize);
            $!jf_grid.jf_isChanged = True;
            CATCH { default {
                my $jcaughtN81875 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81875, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81875;
                } else {
                    JR.throw($jcaughtN81875);
                }
            } }
        }
    }
    method setDefaultGrid_0() {
        my $xPixelsPerWorkAreaPixel = JR.div(self.getWidth_0(), self.getCanvasDimension_0().getWidth_0());
        my $yPixelsPerWorkAreaPixel = JR.div(self.getHeight_0(), self.getCanvasDimension_0().getHeight_0());
        self.setGrid_2(1, 1);
        $!jf_grid.jf_isChanged = True;
    }
    method getAngle_0() {
        return $!jf_angle;
    }
    method setAngle_1($angle is copy) {
        $!jf_angle = $angle;
    }
    method addAngle_1($angle is copy) {
        self.setAngle_1(($!jf_angle + $angle));
    }
    method explodeAll_0() {
        my $newPoints = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $graphicItemArray = self.getGraphicItemHashMap_0().keySet_0().toArray_0();
        my $size = $graphicItemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $graphicItemNode = $graphicItemArray[$index];
            my $graphicItem = self.getGraphicItemHashMap_0().get_1($graphicItemNode);
            if ((JR.same($graphicItem.getName_0(), JR.c('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem').getStaticName_0()))) {
                while (($graphicItem.getPointsInterface_0().getSize_0() > 2)) {
                    my $newGraphicItem = JR.c('org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory').getInstance_0().getInstance_1($graphicItem.getName_0()).getInstance_1(self);
                    my $pointOne = JR.c('org::allbinary::graphics::GPoint').getInstance_1($graphicItem.removePoint_0());
                    my $pointTwo = JR.c('org::allbinary::graphics::GPoint').getInstance_1($graphicItem.removePoint_0());
                    if (((($pointOne).defined) && (($pointTwo).defined))) {
                        $newGraphicItem.addPoint_1($pointOne);
                        $newGraphicItem.addPoint_1($pointTwo);
                    }
                    $newPoints.add_1($newGraphicItem);
                }
            }
        }
        }
        my $size2 = $newPoints.size_0();
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            my $newGraphicItem = $newPoints.get_1($index);
            $!jf_canvasTreeNode.add_1($newGraphicItem.getTreeNode_0());
            self.getGraphicItemHashMap_0().put_2($newGraphicItem.getTreeNode_0(), $newGraphicItem);
        }
        }
        $!jf_workAreaJTreeJPanel.updateTree_0();
        $!jf_workAreaJTreeJPanel.expand_0();
        $!jf_workAreaJTreeJPanel.repaint_0();
    }
    method explode_2($howMuch is copy, $explosionType is copy) {
        my $graphicItemArray = self.getGraphicItemHashMap_0().keySet_0().toArray_0();
        my $size = $graphicItemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = self.getGraphicItemHashMap_0().get_1($graphicItemArray[$index]);
            my $basicArrayList = JR.c('org::allbinary::animation::VectorExplosionGenerator').getInstance_0().createList_3($item.getPointsInterface_0().getPoints_0(), $howMuch, JR.c('org::allbinary::animation::VectorExplosionGenerator').getInstance_0().jf_RANDOM);
            my $newPoints = JR.c('org::allbinary::graphics::j2me::workarea::tools::Points').new.jinit_Points_0();
            $newPoints.addPoints_1($basicArrayList);
            $item.setPointsInterface_1($newPoints);
            my $angleDelta = JR.c('org::allbinary::graphics::pipeline::RandomRotationFactory').getInstance_0().getNextRandomAngle_1($howMuch);
            $item.setAngle_1($angleDelta);
        }
        }
        self.repaint_0();
    }
    method mirror_0() {
        my $width = self.getCanvasDimension_0().getWidth_0();
        my $graphicItemArray = self.getGraphicItemHashMap_0().keySet_0().toArray_0();
        my $size = $graphicItemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = self.getGraphicItemHashMap_0().get_1($graphicItemArray[$index]);
            my $basicArrayList = JR.c('org::allbinary::animation::VectorMirrorGenerator').getInstance_0().getInstance_2($item.getPointsInterface_0().getPoints_0(), $width);
            my $newPoints = JR.c('org::allbinary::graphics::j2me::workarea::tools::Points').new.jinit_Points_0();
            $newPoints.addPoints_1($basicArrayList);
            $item.setPointsInterface_1($newPoints);
        }
        }
        self.repaint_0();
    }
    method center_0() {
        JR.c('org::allbinary::animation::vector::VectorCenterGenerator').new.jinit_VectorCenterGenerator_0().transform_1(self.getGraphicItemHashMap_0());
        self.repaint_0();
    }
    method setNewTool_0() {
        {
            JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1('Tool Selected');
            $!jf_selectedTool = JR.c('org::allbinary::graphics::j2me::workarea::tools::ToolFactory').getInstance_0().getSelectedToolFactory_0().getInstance_1(self);
            my $newNode = $!jf_selectedTool.getTreeNode_0();
            self.getGraphicItemHashMap_0().put_2($newNode, $!jf_selectedTool);
            $!jf_canvasTreeNode.add_1($newNode);
            if ((!(self.getSelectedTool_0()).defined)) {
                JR.throw(JR.c('org::allbinary::graphics::j2me::GraphicsException').new.jinit_GraphicsException_3('No Tool Selected', self, 'setSelectedTool'));
            }
            CATCH { default {
                my $jcaughtN85242 = JR.caught($_);
                if (JR.instanceOf($jcaughtN85242, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN85242;
                } else {
                    JR.throw($jcaughtN85242);
                }
            } }
        }
    }
    method duplicateGraphicItem_1($graphicItem is copy) {
        my $graphicItemClone = $graphicItem.duplicate_0();
        self.getGraphicItemHashMap_0().put_2($graphicItemClone.getTreeNode_0(), $graphicItemClone);
        $!jf_canvasTreeNode.add_1($graphicItemClone.getTreeNode_0());
    }
    method duplicateGraphicItemHashMap_1($hashMap is copy) {
        my $mutableTreeNodeArray = $hashMap.keySet_0().toArray_0();
        my $size = $mutableTreeNodeArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $treeNode = $mutableTreeNodeArray[$index];
            my $graphicItem = $hashMap.get_1($treeNode);
            self.duplicateGraphicItem_1($graphicItem);
        }
        }
    }
    method getGraphicItemHashMap_0() {
        return $!jf_graphicItemHashMap;
    }
    method getXPixelsPerWorkAreaPixel_0() {
        my $x = JR.div(JR.arith('MULTIPLY', self.getGrid_0().jf_grid.getX_0(), (JR.arith('MINUS', self.getWidth_0(), 10))), self.getCanvasDimension_0().getWidth_0());
        if ((self.getGrid_0().getZoom_0() == 1)) {
            return 1;
        } else {
            return $x;
        }
    }
    method getYPixelsPerWorkAreaPixel_0() {
        my $y = JR.div(JR.arith('MULTIPLY', self.getGrid_0().jf_grid.getY_0(), (JR.arith('MINUS', self.getHeight_0(), 10))), self.getCanvasDimension_0().getHeight_0());
        if ((self.getGrid_0().getZoom_0() == 1)) {
            return 1;
        } else {
            return $y;
        }
    }
    method getSelectedTool_0() {
        return $!jf_selectedTool;
    }
    method drawItems_1($graphics is copy) {
        my $angleDouble = $!jf_angle;
        my $graphicItemArray = self.getGraphicItemHashMap_0().keySet_0().toArray_0();
        my $size = $graphicItemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = self.getGraphicItemHashMap_0().get_1($graphicItemArray[$index]);
            $item.paint_5($graphics, $angleDouble, self.getCanvasDimension_0(), self.getXPixelsPerWorkAreaPixel_0(), self.getYPixelsPerWorkAreaPixel_0());
        }
        }
    }
    method drawGrid_1($graphics is copy) {
        my $xAdjust = JR.div((JR.rem(self.getWidth_0(), self.getXPixelsPerWorkAreaPixel_0())), 2);
        my $yAdjust = JR.div((JR.rem(self.getHeight_0(), self.getYPixelsPerWorkAreaPixel_0())), 2);
        my $xLeft = $xAdjust;
        my $yUpper = $yAdjust;
        my $xRight = JR.arith('MINUS', self.getWidth_0(), $xAdjust);
        my $yLower = JR.arith('MINUS', self.getHeight_0(), $yAdjust);
        $graphics.setColor_1($jsf_CanvasJPanel__gridColor);
        {
            my $value = $yAdjust;
            loop (; ($value <= JR.arith('MINUS', self.getHeight_0(), $yAdjust)); $value = JR.i32($value + self.getYPixelsPerWorkAreaPixel_0())) {
            $graphics.drawLine_4($xLeft, $value, $xRight, $value);
        }
        }
        {
            my $value = $xAdjust;
            loop (; ($value <= JR.arith('MINUS', self.getWidth_0(), $xAdjust)); $value = JR.i32($value + self.getYPixelsPerWorkAreaPixel_0())) {
            $graphics.drawLine_4($value, $yUpper, $value, $yLower);
        }
        }
    }
    method paint_1($graphics is copy) {
        {
            if (self.getGrid_0().jf_isChanged) {
                $graphics.setColor_1($jsf_CanvasJPanel__backgroundColor);
                $graphics.fillRect_4(0, 0, self.getWidth_0(), self.getHeight_0());
                if ((((self.getGrid_0().getZoom_0() > 2) && self.getGrid_0().jf_isGridOn) && self.getGrid_0().jf_isGridPossible)) {
                    self.setDefaultGrid_0();
                    self.drawGrid_1($graphics);
                }
                self.drawItems_1($graphics);
                $graphics.drawString_3(self.getAngle_0().toString_0(), JR.arith('MINUS', self.getWidth_0(), 75), JR.arith('MINUS', self.getHeight_0(), 15));
                $!jf_grid.jf_isChanged = False;
            }
            CATCH { default {
                my $jcaughtN87791 = JR.caught($_);
                if (JR.instanceOf($jcaughtN87791, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN87791;
                } else {
                    JR.throw($jcaughtN87791);
                }
            } }
        }
    }
    method repaint_0() {
        if ((($!jf_grid).defined)) {
            $!jf_grid.jf_isChanged = True;
        }
        self.javax::swing::JPanel::repaint_0();
    }
    method toDom_0() {
        return JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasDom').new.jinit_CanvasDom_1(self).toDom_0();
    }
    method changed_0() {
        $!jf_grid.jf_isChanged = True;
    }
    method mouseClicked_1($mouseEvent is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatusNoLog_1((JR.s(JR.c('org::allbinary::graphics::j2me::workarea::tools::MouseStrings').getInstance_0().jf_MOUSE_CLICKED_LABEL) ~ JR.str(self.logMouseEvent_1($mouseEvent))));
        if ((((self.getSelectedTool_0()).defined) && self.getSelectedTool_0().isActive_0())) {
            my $graphicItem = self.getSelectedTool_0();
            $graphicItem.mouseClicked_3($mouseEvent, self.getXPixelsPerWorkAreaPixel_0(), self.getYPixelsPerWorkAreaPixel_0());
        } else {
            self.setNewTool_0();
            my $graphicItem = self.getSelectedTool_0();
            if ((($graphicItem).defined)) {
                $graphicItem.mouseClicked_3($mouseEvent, self.getXPixelsPerWorkAreaPixel_0(), self.getYPixelsPerWorkAreaPixel_0());
            }
        }
        $!jf_grid.jf_isChanged = True;
        self.repaint_0();
        $!jf_workAreaJTreeJPanel.updateTree_0();
        $!jf_workAreaJTreeJPanel.expand_0();
        $!jf_workAreaJTreeJPanel.repaint_0();
    }
    method mouseEntered_1($mouseEvent is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatusNoLog_1(self.logMouseEvent_1($mouseEvent));
    }
    method mouseExited_1($mouseEvent is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatusNoLog_1(self.logMouseEvent_1($mouseEvent));
    }
    method mousePressed_1($mouseEvent is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatusNoLog_1((JR.s(JR.c('org::allbinary::graphics::j2me::workarea::tools::MouseStrings').getInstance_0().jf_MOUSE_PRESSED_LABEL) ~ JR.str(self.logMouseEvent_1($mouseEvent))));
        if (((self.getSelectedTool_0()).defined)) {
            my $graphicItem = self.getSelectedTool_0();
            $graphicItem.mousePressed_3($mouseEvent, self.getXPixelsPerWorkAreaPixel_0(), self.getYPixelsPerWorkAreaPixel_0());
        }
        self.requestFocus_0();
        $!jf_grid.jf_isChanged = True;
        self.repaint_0();
    }
    method mouseReleased_1($mouseEvent is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatusNoLog_1((JR.s(JR.c('org::allbinary::graphics::j2me::workarea::tools::MouseStrings').getInstance_0().jf_MOUSE_RELEASED_LABEL) ~ JR.str(self.logMouseEvent_1($mouseEvent))));
        my $graphicItem = self.getSelectedTool_0();
        if ((($graphicItem).defined)) {
            $graphicItem.mouseReleased_3($mouseEvent, self.getXPixelsPerWorkAreaPixel_0(), self.getYPixelsPerWorkAreaPixel_0());
        }
        self.requestFocus_0();
        $!jf_grid.jf_isChanged = True;
        self.repaint_0();
    }
    method mouseDragged_1($mouseEvent is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatusNoLog_1((JR.s(JR.c('org::allbinary::graphics::j2me::workarea::tools::MouseStrings').getInstance_0().jf_MOUSE_DRAGGED_LABEL) ~ JR.str(self.logMouseEvent_1($mouseEvent))));
        my $graphicItem = self.getSelectedTool_0();
        if ((($graphicItem).defined)) {
            $graphicItem.mouseDragged_3($mouseEvent, self.getXPixelsPerWorkAreaPixel_0(), self.getYPixelsPerWorkAreaPixel_0());
        }
        self.requestFocus_0();
        $!jf_grid.jf_isChanged = True;
        self.repaint_0();
    }
    method mouseMoved_1($mouseEvent is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatusNoLog_1((JR.s(JR.c('org::allbinary::graphics::j2me::workarea::tools::MouseStrings').getInstance_0().jf_MOUSE_MOVED_LABEL) ~ JR.str(self.logMouseEvent_1($mouseEvent))));
        if ((((self.getSelectedTool_0()).defined) && self.getSelectedTool_0().isActive_0())) {
            my $graphicItem = self.getSelectedTool_0();
            $graphicItem.mouseMoved_3($mouseEvent, self.getXPixelsPerWorkAreaPixel_0(), self.getYPixelsPerWorkAreaPixel_0());
        }
        self.requestFocus_0();
        $!jf_grid.jf_isChanged = True;
        self.repaint_0();
    }
    method logMouseEvent_1($mouseEvent is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_X_LABEL);
        $stringBuffer.appendint_1(JR.idiv($mouseEvent.getX_0(), self.getXPixelsPerWorkAreaPixel_0()));
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1(JR.c('org::allbinary::math::PositionStrings').getInstance_0().jf_Y_LABEL);
        $stringBuffer.appendint_1(JR.idiv($mouseEvent.getY_0(), self.getYPixelsPerWorkAreaPixel_0()));
        return $stringBuffer.toString_0();
    }
    method keyPressed_1($keyEvent is copy) {
        JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1('Key Pressed');
        {
            my $graphicItemArray = $!jf_graphicItemHashMap.keySet_0().toArray_0();
            my $size = $graphicItemArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $graphicItemInterface = $!jf_graphicItemHashMap.get_1($graphicItemArray[$index]);
                my $keyCode = $keyEvent.getKeyCode_0();
                if ($graphicItemInterface.isActive_0()) {
                    if ((JR.same($keyCode, $keyEvent.jf_VK_UP))) {
                        $graphicItemInterface.translate_2(0, JR.i32(-1));
                    } elsif ((JR.same($keyCode, $keyEvent.jf_VK_DOWN))) {
                        $graphicItemInterface.translate_2(0, 1);
                    } elsif ((JR.same($keyCode, $keyEvent.jf_VK_LEFT))) {
                        $graphicItemInterface.translate_2(JR.i32(-1), 0);
                    } elsif ((JR.same($keyCode, $keyEvent.jf_VK_RIGHT))) {
                        $graphicItemInterface.translate_2(1, 0);
                    }
                }
            }
            }
            CATCH { default {
                my $jcaughtN90922 = JR.caught($_);
                if (JR.instanceOf($jcaughtN90922, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN90922;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $!jf_gameInputStrings.jf_KEY_PRESSED, $e);
                } else {
                    JR.throw($jcaughtN90922);
                }
            } }
        }
        if ((((self.getSelectedTool_0()).defined) && self.getSelectedTool_0().isActive_0())) {
            JR.c('org::allbinary::graphics::j2me::StatusFactory').getInstance_0().setStatus_1('Key Pressed for Tool');
            my $graphicItem = self.getSelectedTool_0();
            $graphicItem.keyPressed_1($keyEvent);
        } else {
            self.setNewTool_0();
        }
        $!jf_grid.jf_isChanged = True;
        self.repaint_0();
    }
    method keyReleased_1($keyEvent is copy) {
    }
    method keyTyped_1($keyEvent is copy) {
    }
    method delete_1($evt is copy) {
        self.getGraphicItemHashMap_0().remove_1($evt.getTreeNode_0());
        $!jf_workAreaJTreeJPanel.updateTree_0();
        $!jf_workAreaJTreeJPanel.expand_0();
        $!jf_workAreaJTreeJPanel.repaint_0();
    }
    method deselect_1($evt is copy) {
        my $graphicItemInterface = self.getGraphicItemHashMap_0().get_1($evt.getTreeNode_0());
        if ((($graphicItemInterface).defined)) {
            $graphicItemInterface.setColor_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::Color').jsget_WHITE);
            $graphicItemInterface.deactivate_0();
            $!jf_workAreaJTreeJPanel.repaint_0();
        }
    }
    method highlight_1($evt is copy) {
        my $graphicItemInterface = self.getGraphicItemHashMap_0().get_1($evt.getTreeNode_0());
        if ((($graphicItemInterface).defined)) {
            $graphicItemInterface.setColor_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::Color').jsget_YELLOW);
            $graphicItemInterface.activate_0();
            $!jf_workAreaJTreeJPanel.repaint_0();
        }
    }
    method duplicate_0() {
        my $newCanvasJPanel = JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel').new.jinit_CanvasJPanel_4($!jf_workAreaJTreeJPanel, self.getSize_0(), self.getCanvasDimension_0().getWidth_0(), self.getCanvasDimension_0().getHeight_0());
        $newCanvasJPanel.setGrid_1(self.getGrid_0().getGrid_0());
        $newCanvasJPanel.setAngle_1(self.getAngle_0());
        $newCanvasJPanel.duplicateGraphicItemHashMap_1(self.getGraphicItemHashMap_0());
        $!jf_workAreaJTreeJPanel.updateTree_0();
        $!jf_workAreaJTreeJPanel.expand_0();
        $!jf_workAreaJTreeJPanel.repaint_0();
        return $newCanvasJPanel;
    }
    method duplicate_1($event is copy) {
        my $treeNode = $event.getTreeNode_0();
        my $graphicItem = self.getGraphicItemHashMap_0().get_1($treeNode);
        if ((($graphicItem).defined)) {
            self.duplicateGraphicItem_1($graphicItem);
            $!jf_workAreaJTreeJPanel.updateTree_0();
            $!jf_workAreaJTreeJPanel.expand_0();
            $!jf_workAreaJTreeJPanel.repaint_0();
        }
    }
    method rotate_1($event is copy) {
        my $treeNode = $event.getTreeNode_0();
        my $graphicItem = self.getGraphicItemHashMap_0().get_1($treeNode);
        if ((($graphicItem).defined)) {
            $graphicItem.addAngle_1($event.getAngle_0());
        }
    }
    method getCanvasDimension_0() {
        return $!jf_canvasDimension;
    }
    method setCanvasDimension_1($canvasDimension is copy) {
        $!jf_canvasDimension = $canvasDimension;
    }
    method getGrid_0() {
        return $!jf_grid;
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel', org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel);

