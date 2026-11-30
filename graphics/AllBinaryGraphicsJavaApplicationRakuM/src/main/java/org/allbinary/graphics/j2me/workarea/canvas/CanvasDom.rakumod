# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_CanvasDom;
my $jsf_CanvasDom__FRAME = 'frame';
my $jsf_CanvasDom__ROTATE = 'rotate';
my $jsf_CanvasDom__SIZE = 'size';
my $jsf_CanvasDom__X = 'X';
my $jsf_CanvasDom__Y = 'Y';
my $jsf_CanvasDom__ZOOM = 'zoom';
my $jsf_CanvasDom__GRID = 'grid';
my $jsf_CanvasDom__ENABLED = 'enabled';
my $jsf_CanvasDom__POSSIBLE = 'possible';
my $jsf_CanvasDom__GRAPHICITEMS = 'graphicItems';
my $jsf_CanvasDom__REAL_SIZE = 'realSize';

class org::allbinary::graphics::j2me::workarea::canvas::CanvasDom is java::lang::Object {
    has $.jf_graphicsStrings is rw = Any;
    has $.jf_graphicItemHashMap is rw = Any;
    has $.jf_angle is rw = 0e0;
    has $.jf_dimension is rw = Any;
    has $.jf_grid is rw = Any;

    submethod TWEAK() { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; }

    method jclinit() {
        return if $jci_CanvasDom;
        $jci_CanvasDom = True;
    }
    method jsget_FRAME() is rw { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; $jsf_CanvasDom__FRAME }
    method jsget_ROTATE() is rw { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; $jsf_CanvasDom__ROTATE }
    method jsget_SIZE() is rw { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; $jsf_CanvasDom__SIZE }
    method jsget_X() is rw { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; $jsf_CanvasDom__X }
    method jsget_Y() is rw { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; $jsf_CanvasDom__Y }
    method jsget_ZOOM() is rw { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; $jsf_CanvasDom__ZOOM }
    method jsget_GRID() is rw { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; $jsf_CanvasDom__GRID }
    method jsget_ENABLED() is rw { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; $jsf_CanvasDom__ENABLED }
    method jsget_POSSIBLE() is rw { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; $jsf_CanvasDom__POSSIBLE }
    method jsget_GRAPHICITEMS() is rw { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; $jsf_CanvasDom__GRAPHICITEMS }
    method jsget_REAL_SIZE() is rw { $jci_CanvasDom or org::allbinary::graphics::j2me::workarea::canvas::CanvasDom.jclinit; $jsf_CanvasDom__REAL_SIZE }

    method initFields_CanvasDom() {
        $!jf_graphicsStrings = JR.c('org::allbinary::graphics::GraphicsStrings').getInstance_0();
        self;
    }
    multi method jinit_CanvasDom_1($canvasNode is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_CanvasDom();
        $!jf_grid = JR.c('org::allbinary::graphics::j2me::workarea::canvas::Grid').new.jinit_Grid_0();
        $!jf_grid.jf_grid = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2(0, 0);
        $!jf_dimension = JR.c('org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension').new.jinit_IntegerDimension_2(0, 0);
        my $name = $canvasNode.getNodeName_0();
        if (($name.compareTo_1($jsf_CanvasDom__FRAME) == 0)) {
            $!jf_graphicItemHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $angleNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_CanvasDom__ROTATE, $canvasNode.getChildNodes_0());
            my $angleTextNode = $angleNode.getFirstChild_0();
            my $angle = $angleTextNode.getNodeValue_0().doubleValue_0();
            self.setAngle_1($angle);
            my $sizeNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_CanvasDom__SIZE, $canvasNode.getChildNodes_0());
            my $xNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_CanvasDom__X, $sizeNode.getChildNodes_0());
            my $xTextNode = $xNode.getFirstChild_0();
            my $x = $xTextNode.getNodeValue_0().intValue_0();
            my $yNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_CanvasDom__Y, $sizeNode.getChildNodes_0());
            my $yTextNode = $yNode.getFirstChild_0();
            my $y = $yTextNode.getNodeValue_0().intValue_0();
            self.setWorkArea_2($x, $y);
            my $zoomNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_CanvasDom__ZOOM, $canvasNode.getChildNodes_0());
            my $zoomTextNode = $zoomNode.getFirstChild_0();
            $!jf_grid.setZoom_1($zoomTextNode.getNodeValue_0().intValue_0());
            my $gridNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_CanvasDom__GRID, $canvasNode.getChildNodes_0());
            my $gridSizeNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_CanvasDom__SIZE, $gridNode.getChildNodes_0());
            my $gridXNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_CanvasDom__X, $gridSizeNode.getChildNodes_0());
            my $gridXTextNode = $gridXNode.getFirstChild_0();
            my $gridX = $gridXTextNode.getNodeValue_0().intValue_0();
            my $gridYNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_CanvasDom__Y, $gridSizeNode.getChildNodes_0());
            my $gridYTextNode = $gridYNode.getFirstChild_0();
            my $gridY = $gridYTextNode.getNodeValue_0().intValue_0();
            self.setGrid_2($gridX, $gridY);
            my $enableNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_CanvasDom__ENABLED, $gridNode.getChildNodes_0());
            my $enableTextNode = $enableNode.getFirstChild_0();
            $!jf_grid.showGrid_1($enableTextNode.getNodeValue_0().booleanValue_0());
            my $possibleNode = JR.c('org::allbinary::dom::DomHelper').getInstance_0().searchNodeList_2($jsf_CanvasDom__POSSIBLE, $gridNode.getChildNodes_0());
            my $possibleTextNode = $possibleNode.getFirstChild_0();
            $!jf_grid.jf_isGridPossible = $possibleTextNode.getNodeValue_0().booleanValue_0();
            my $graphicItemNodeList = JR.c('org::allbinary::dom::DomHelper').getInstance_0().getChildrenWithoutTextNodes_2($jsf_CanvasDom__GRAPHICITEMS, $canvasNode.getChildNodes_0());
            if ((($graphicItemNodeList).defined)) {
                $!jf_graphicItemHashMap = JR.c('org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory').getInstance_0().getInstance_1($graphicItemNodeList);
            }
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Frame Element Not Found but Found: ') ~ JR.s($name))));
        }
        self;
    }
    multi method jinit_CanvasDom_1($canvasJPanel is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel')) }) {
        self.jinit_Object_0();
        self.initFields_CanvasDom();
        $!jf_angle = $canvasJPanel.getAngle_0();
        $!jf_graphicItemHashMap = $canvasJPanel.getGraphicItemHashMap_0();
        $!jf_dimension = $canvasJPanel.getCanvasDimension_0();
        $!jf_grid = JR.c('org::allbinary::graphics::j2me::workarea::canvas::Grid').new.jinit_Grid_1($canvasJPanel.getGrid_0());
        $!jf_angle = $canvasJPanel.getAngle_0();
        self;
    }
    method getAngle_0() {
        return $!jf_angle;
    }
    method getGraphicItemHashMap_0() {
        return $!jf_graphicItemHashMap;
    }
    method setAngle_1($angle is copy) {
        $!jf_angle = $angle;
    }
    method setWorkArea_2($x is copy, $y is copy) {
        self.setDimension_1(JR.c('org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension').new.jinit_IntegerDimension_2($x, $y));
    }
    method setGrid_2($gridX is copy, $gridY is copy) {
        $!jf_grid.jf_grid = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($gridX, $gridY);
    }
    method getPointNode_2($point is copy, $pointName is copy) {
        my $document = JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel').getDocument_0();
        my $pointNode = $document.createElement_1($pointName);
        my $xNode = $document.createElement_1($jsf_CanvasDom__X);
        my $xTextNode = $document.createTextNode_1(JR.c('java::lang::Integer').toString_1($point.getX_0()));
        $xNode.appendChild_1($xTextNode);
        my $yNode = $document.createElement_1($jsf_CanvasDom__Y);
        my $yTextNode = $document.createTextNode_1(JR.c('java::lang::Integer').toString_1($point.getY_0()));
        $yNode.appendChild_1($yTextNode);
        $pointNode.appendChild_1($xNode);
        $pointNode.appendChild_1($yNode);
        return $pointNode;
    }
    method toDom_0() {
        my $document = JR.c('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel').getDocument_0();
        my $frameNode = $document.createElement_1($jsf_CanvasDom__FRAME);
        my $angleNode = $document.createElement_1($jsf_CanvasDom__ROTATE);
        my $angleTextNode = $document.createTextNode_1(self.getAngle_0().toString_0());
        $angleNode.appendChild_1($angleTextNode);
        my $sizeNode = self.getPointNode_2(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2(self.getDimension_0().getWidth_0(), self.getDimension_0().getHeight_0()), $jsf_CanvasDom__SIZE);
        my $zoomNode = $document.createElement_1($jsf_CanvasDom__ZOOM);
        my $zoomTextNode = $document.createTextNode_1(self.getGrid_0().getZoom_0().toString_0());
        $zoomNode.appendChild_1($zoomTextNode);
        my $gridNode = $document.createElement_1($jsf_CanvasDom__GRID);
        my $gridSizeNode = self.getPointNode_2(self.getGrid_0().jf_grid, $jsf_CanvasDom__SIZE);
        $gridNode.appendChild_1($gridSizeNode);
        my $enableNode = $document.createElement_1($jsf_CanvasDom__ENABLED);
        my $enableTextNode = $document.createTextNode_1(self.getGrid_0().isGridOn_0().toString_0());
        $enableNode.appendChild_1($enableTextNode);
        $gridNode.appendChild_1($enableNode);
        my $possibleNode = $document.createElement_1($jsf_CanvasDom__POSSIBLE);
        my $possibleTextNode = $document.createTextNode_1(self.getGrid_0().isGridPossible_0().toString_0());
        $possibleNode.appendChild_1($possibleTextNode);
        $gridNode.appendChild_1($possibleNode);
        my $realSizeNode = $document.createElement_1($jsf_CanvasDom__REAL_SIZE);
        my $vectorCenterGenerator = JR.c('org::allbinary::animation::vector::VectorCenterGenerator').new.jinit_VectorCenterGenerator_0();
        $vectorCenterGenerator.calculate_1(self.getGraphicItemHashMap_0());
        my $widthNode = $document.createElement_1($!jf_graphicsStrings.jf_WIDTH);
        my $widthTextNode = $document.createTextNode_1(JR.c('java::lang::Integer').toString_1($vectorCenterGenerator.getWidth_0()));
        $widthNode.appendChild_1($widthTextNode);
        $realSizeNode.appendChild_1($widthNode);
        my $heightNode = $document.createElement_1($!jf_graphicsStrings.jf_HEIGHT);
        my $heightTextNode = $document.createTextNode_1(JR.c('java::lang::Integer').toString_1($vectorCenterGenerator.getHeight_0()));
        $heightNode.appendChild_1($heightTextNode);
        $realSizeNode.appendChild_1($heightNode);
        $frameNode.appendChild_1($angleNode);
        $frameNode.appendChild_1($sizeNode);
        $frameNode.appendChild_1($zoomNode);
        $frameNode.appendChild_1($gridNode);
        $frameNode.appendChild_1($realSizeNode);
        my $graphicItemNode = $document.createElement_1($jsf_CanvasDom__GRAPHICITEMS);
        my $graphicItemArray = self.getGraphicItemHashMap_0().keySet_0().toArray_0();
        my $size = $graphicItemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = $!jf_graphicItemHashMap.get_1($graphicItemArray[$index]);
            if ((JR.same($item.getName_0(), JR.c('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem').getStaticName_0()))) {
                if ($item.isValid_0()) {
                    $graphicItemNode.appendChild_1($item.toDom_1(self));
                }
            }
        }
        }
        $frameNode.appendChild_1($graphicItemNode);
        return $frameNode;
    }
    method getDimension_0() {
        return $!jf_dimension;
    }
    method setDimension_1($dimension is copy) {
        $!jf_dimension = $dimension;
    }
    method getGrid_0() {
        return $!jf_grid;
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::canvas::CanvasDom', org::allbinary::graphics::j2me::workarea::canvas::CanvasDom);

