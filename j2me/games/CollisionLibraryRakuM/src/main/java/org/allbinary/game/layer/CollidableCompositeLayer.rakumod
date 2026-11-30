# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::AllBinaryGameLayer;
need org::allbinary::game::collision::CollidableInterfaceCompositeInterface;
my $jci_CollidableCompositeLayer;
my $jsf_CollidableCompositeLayer__NULL_COLLIDABLE_COMPOSITE_LAYER = Any;

class org::allbinary::game::layer::CollidableCompositeLayer is org::allbinary::game::layer::AllBinaryGameLayer does org::allbinary::game::collision::CollidableInterfaceCompositeInterface {
    has $.jf_collidableInferface is rw = Any;

    submethod TWEAK() { $jci_CollidableCompositeLayer or org::allbinary::game::layer::CollidableCompositeLayer.jclinit; }

    method jclinit() {
        return if $jci_CollidableCompositeLayer;
        $jci_CollidableCompositeLayer = True;
        org::allbinary::game::layer::AllBinaryGameLayer.jclinit;
        $jsf_CollidableCompositeLayer__NULL_COLLIDABLE_COMPOSITE_LAYER = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_NULL_COLLIDABLE_COMPOSITE_LAYER() is rw { $jci_CollidableCompositeLayer or org::allbinary::game::layer::CollidableCompositeLayer.jclinit; $jsf_CollidableCompositeLayer__NULL_COLLIDABLE_COMPOSITE_LAYER }

    method initFields_CollidableCompositeLayer() {
        $!jf_collidableInferface = JR.c('org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory').getInstance_0().createBehavior_0();
        self;
    }
    method getNullInstance_0() {
        $jci_CollidableCompositeLayer or org::allbinary::game::layer::CollidableCompositeLayer.jclinit;
        if ((JR.same($jsf_CollidableCompositeLayer__NULL_COLLIDABLE_COMPOSITE_LAYER, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_CollidableCompositeLayer__NULL_COLLIDABLE_COMPOSITE_LAYER = JR.c('org::allbinary::game::layer::CollidableCompositeLayer').new.jinit_CollidableCompositeLayer_4(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON, JR.c('org::allbinary::view::ViewPositionBase').jsget_NULL_VIEW_POSITION, JR.c('org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory').getInstance_0());
        }
        return $jsf_CollidableCompositeLayer__NULL_COLLIDABLE_COMPOSITE_LAYER;
    }
    method jinit_CollidableCompositeLayer_4($name is copy, $layerInfo is copy, $viewPosition is copy, $collidableBaseBehaviorFactory is copy) {
        self.jinit_AllBinaryGameLayer_3($name, $layerInfo, $viewPosition);
        self.initFields_CollidableCompositeLayer();
        if ((!JR.same($collidableBaseBehaviorFactory, JR.c('org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory').getInstance_0()))) {
            self.setCollidableInferface_1($collidableBaseBehaviorFactory.createBehavior_0());
        }
        self;
    }
    method getArtificialIntelligenceInterface_0() {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2(self.jf_commonStrings.jf_NOT_IMPLEMENTED, self);
        return JR.c('org::allbinary::ai::ArtificialIntelligence').getInstance_0();
    }
    method getCollidableInferface_0() {
        return $!jf_collidableInferface;
    }
    method setCollidableInferface_1($collidableInferface is copy) {
        $!jf_collidableInferface = $collidableInferface;
    }
    method implmentsCollidableInterface_0() {
        return True;
    }
    method toStringAppend_1($stringBuffer is copy) {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        self.org::allbinary::game::layer::AllBinaryGameLayer::toStringAppend_1($stringBuffer);
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1(self.getCollidableInferface_0().toString_0());
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        self.toStringAppend_1($stringBuffer);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::layer::CollidableCompositeLayer', org::allbinary::game::layer::CollidableCompositeLayer);

