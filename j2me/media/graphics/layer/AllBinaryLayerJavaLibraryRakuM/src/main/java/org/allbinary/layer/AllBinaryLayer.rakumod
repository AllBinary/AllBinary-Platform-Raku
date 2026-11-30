# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::Layer;
need org::allbinary::layer::LayerInterface;
my $jci_AllBinaryLayer;
my $jsf_AllBinaryLayer__NULL_ALLBINARY_LAYER = Any;
my $jsf_AllBinaryLayer__TYPE = 'Type: ';

class org::allbinary::layer::AllBinaryLayer is org::allbinary::layer::Layer does org::allbinary::layer::LayerInterface {
    has $.jf_viewPositionEvent is rw = Any;
    has $.jf_halfWidth is rw = 0;
    has $.jf_halfHeight is rw = 0;
    has $.jf_name is rw = Any;
    has $.jf_viewPosition is rw = Any;

    submethod TWEAK() { $jci_AllBinaryLayer or org::allbinary::layer::AllBinaryLayer.jclinit; }

    method jclinit() {
        return if $jci_AllBinaryLayer;
        $jci_AllBinaryLayer = True;
        org::allbinary::layer::Layer.jclinit;
        $jsf_AllBinaryLayer__NULL_ALLBINARY_LAYER = JR.c('org::allbinary::layer::AllBinaryLayer').new.jinit_AllBinaryLayer_3(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON, JR.c('org::allbinary::view::ViewPositionBase').jsget_NULL_VIEW_POSITION);
    }
    method jsget_NULL_ALLBINARY_LAYER() is rw { $jci_AllBinaryLayer or org::allbinary::layer::AllBinaryLayer.jclinit; $jsf_AllBinaryLayer__NULL_ALLBINARY_LAYER }
    method jsget_TYPE() is rw { $jci_AllBinaryLayer or org::allbinary::layer::AllBinaryLayer.jclinit; $jsf_AllBinaryLayer__TYPE }

    method initFields_AllBinaryLayer() {
        $!jf_viewPositionEvent = JR.c('org::allbinary::view::event::ViewPositionEvent').new.jinit_ViewPositionEvent_1(self);
        $!jf_viewPosition = JR.c('org::allbinary::view::ViewPositionBase').jsget_NULL_VIEW_POSITION;
        self;
    }
    method jinit_AllBinaryLayer_3($name is copy, $rectangle is copy, $viewPosition is copy) {
        self.jinit_Layer_2($rectangle.getWidth_0(), $rectangle.getHeight_0());
        self.initFields_AllBinaryLayer();
        my $localName = Any;
        $localName = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($name).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_COLON).append_1(JR.c('java::lang::Integer').toHexString_1(JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(self))).toString_0();
        $!jf_name = $localName;
        my $point = $rectangle.getPoint_0();
        self.setPosition_3($point.getX_0(), $point.getY_0(), $point.getZ_0());
        self.setHalfWidth_1((JR.shr(self.getWidth_0(), 1)));
        self.setHalfHeight_1((JR.shr(self.getHeight_0(), 1)));
        $!jf_viewPosition = $viewPosition;
        $!jf_viewPosition.setAllbinaryLayer_1(self);
        self;
    }
    method setPosition_3($x is copy, $y is copy, $z is copy) {
        self.org::allbinary::layer::Layer::setPosition_3($x, $y, $z);
    }
    method moveDXYZ_3($dx is copy, $dy is copy, $dz is copy) {
        self.org::allbinary::layer::Layer::moveDXYZ_3($dx, $dy, $dz);
    }
    method getXP_0() {
        return self.org::allbinary::layer::Layer::getXP_0();
    }
    method getYP_0() {
        return self.org::allbinary::layer::Layer::getYP_0();
    }
    method getZP_0() {
        return self.org::allbinary::layer::Layer::getZP_0();
    }
    method getWidth_0() {
        return self.org::allbinary::layer::Layer::getWidth_0();
    }
    method getHeight_0() {
        return self.org::allbinary::layer::Layer::getHeight_0();
    }
    method setVisible_1($visible is copy) {
        self.org::allbinary::layer::Layer::setVisible_1($visible);
    }
    method isVisible_0() {
        return self.org::allbinary::layer::Layer::isVisible_0();
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::layer::Layer::paint_1($graphics);
    }
    method onChangeEvent_1($layerManagerEvent is copy) {
    }
    method paintThreed_1($graphics is copy) {
    }
    method getX2_0() {
        return JR.i32(self.getXP_0() + self.getWidth_0());
    }
    method getY2_0() {
        return JR.i32(self.getYP_0() + self.getHeight_0());
    }
    method getZ2_0() {
        return JR.i32((JR.i64(self.getZP_0() + self.getDepth_0())));
    }
    method getName_0() {
        return $!jf_name;
    }
    method setHalfWidth_1($halfWidth is copy) {
        $!jf_halfWidth = $halfWidth;
    }
    method getHalfWidth_0() {
        return $!jf_halfWidth;
    }
    method setHalfHeight_1($halfHeight is copy) {
        $!jf_halfHeight = $halfHeight;
    }
    method getHalfHeight_0() {
        return $!jf_halfHeight;
    }
    method getHalfDepth_0() {
        return JR.idiv(JR.i32(self.getDepth_0()), 2);
    }
    method getViewPosition_0() {
        return $!jf_viewPosition;
    }
    method setViewPosition_1($viewPosition is copy) {
        $!jf_viewPosition = $viewPosition;
    }
    method getGroupInterface_0() {
        return JR.c('org::allbinary::game::identification::BasicGroupFactory').getInstance_0().jf_NONE_ARRAY;
    }
    method implmentsTickableInterface_0() {
        return False;
    }
    method implmentsGameInputInterface_0() {
        return False;
    }
    method implmentsArtificialIntelligenceCompositeInterface_0() {
        return False;
    }
    method implmentsCollidableInterface_0() {
        return False;
    }
    method implementsThreedInterface_0() {
        return JR.c('org::allbinary::graphics::opengles::OpenGLFeatureUtil').getInstance_0().isAnyThreed_0();
    }
    method getType_0() {
        return JR.i32(-1);
    }
    method getMultiPlayerType_0() {
        return JR.i32(-1);
    }
    method toStringAppend_1($stringBuffer is copy) {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $positionStrings = JR.c('org::allbinary::math::PositionStrings').getInstance_0();
        my $commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        $stringBuffer.append_1(self.getName_0());
        $stringBuffer.append_1($commonSeps.jf_COLON);
        $stringBuffer.append_1($jsf_AllBinaryLayer__TYPE);
        $stringBuffer.appendint_1(self.getType_0());
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_X_LABEL);
        $stringBuffer.appendint_1(self.getXP_0());
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_Y_LABEL);
        $stringBuffer.appendint_1(self.getYP_0());
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_Z_LABEL);
        $stringBuffer.appendint_1(self.getZP_0());
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($commonLabels.jf_WIDTH_LABEL);
        $stringBuffer.appendint_1(self.getWidth_0());
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($commonLabels.jf_HEIGHT_LABEL);
        $stringBuffer.appendint_1(self.getHeight_0());
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        self.toStringAppend_1($stringBuffer);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::layer::AllBinaryLayer', org::allbinary::layer::AllBinaryLayer);

