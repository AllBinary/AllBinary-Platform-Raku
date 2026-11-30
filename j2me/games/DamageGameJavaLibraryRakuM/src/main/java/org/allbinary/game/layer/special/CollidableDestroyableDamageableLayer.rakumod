# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::CollidableCompositeLayer;
need org::allbinary::game::combat::destroy::DestroyableInterface;
need org::allbinary::game::combat::damage::DamageableInterface;
need org::allbinary::game::layer::pickup::PickupCompositeInterface;
need org::allbinary::game::layer::special::SpecialGameInputInterface;
my $jci_CollidableDestroyableDamageableLayer;
my $jsf_CollidableDestroyableDamageableLayer__NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = Any;
my $jsf_CollidableDestroyableDamageableLayer__READYFOREXPLOSION = 'ReadyForExplosion: ';

class org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer is org::allbinary::game::layer::CollidableCompositeLayer does org::allbinary::game::combat::destroy::DestroyableInterface does org::allbinary::game::combat::damage::DamageableInterface does org::allbinary::game::layer::pickup::PickupCompositeInterface does org::allbinary::game::layer::special::SpecialGameInputInterface {
    has $.jf_groupInterface is rw = Any;
    has $.jf_readyForExplosion is rw = False;
    has $.jf_initWidth is rw = 0;
    has $.jf_initHeight is rw = 0;
    has $.jf_initX is rw = 0;
    has $.jf_initY is rw = 0;
    has $.jf_initZ is rw = 0;
    has $.jf_partInterfaceArrayP is rw = Any;
    has $.jf_pickupBehavior is rw = Any;
    has $.jf_allBinaryGameLayerManagerP is rw = Any;
    has $.jf_isDraggable is rw = False;
    has $.jf_isDragged is rw = False;
    has $.jf_isDropped is rw = False;

    submethod TWEAK() { $jci_CollidableDestroyableDamageableLayer or org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer.jclinit; }

    method jclinit() {
        return if $jci_CollidableDestroyableDamageableLayer;
        $jci_CollidableDestroyableDamageableLayer = True;
        org::allbinary::game::layer::CollidableCompositeLayer.jclinit;
        $jsf_CollidableDestroyableDamageableLayer__NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER() is rw { $jci_CollidableDestroyableDamageableLayer or org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer.jclinit; $jsf_CollidableDestroyableDamageableLayer__NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER }
    method jsget_READYFOREXPLOSION() is rw { $jci_CollidableDestroyableDamageableLayer or org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer.jclinit; $jsf_CollidableDestroyableDamageableLayer__READYFOREXPLOSION }

    method initFields_CollidableDestroyableDamageableLayer() {
        $!jf_partInterfaceArrayP = JR.c('org::allbinary::game::part::PartInterfaceUtil').getZeroArray_0();
        $!jf_allBinaryGameLayerManagerP = JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').getNullInstance_0();
        $!jf_isDraggable = False;
        $!jf_isDragged = False;
        $!jf_isDropped = False;
        self;
    }
    method getNullInstance_0() {
        $jci_CollidableDestroyableDamageableLayer or org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer.jclinit;
        if ((JR.same($jsf_CollidableDestroyableDamageableLayer__NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_CollidableDestroyableDamageableLayer__NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').new.jinit_CollidableDestroyableDamageableLayer_4(JR.c('org::allbinary::game::identification::BasicGroupFactory').getInstance_0().jf_NONE_ARRAY, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON, JR.c('org::allbinary::view::ViewPositionBase').jsget_NULL_VIEW_POSITION);
        }
        return $jsf_CollidableDestroyableDamageableLayer__NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER;
    }
    method jinit_CollidableDestroyableDamageableLayer_4($groupInterface is copy, $name is copy, $layerInfo is copy, $viewPosition is copy) {
        self.jinit_CollidableCompositeLayer_4($name, $layerInfo, $viewPosition, JR.c('org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory').getInstance_0());
        self.initFields_CollidableDestroyableDamageableLayer();
        $!jf_initWidth = $layerInfo.getWidth_0();
        $!jf_initHeight = $layerInfo.getHeight_0();
        $!jf_groupInterface = $groupInterface;
        $!jf_pickupBehavior = JR.c('org::allbinary::game::layer::pickup::PickupBehavior').getNullInstance_0();
        self;
    }
    method initPosition_0() {
        self.setPosition_3($!jf_initX, $!jf_initY, $!jf_initZ);
    }
    method initPositionXYZ_3($x is copy, $y is copy, $z is copy) {
        $!jf_initX = $x;
        $!jf_initY = $y;
        $!jf_initZ = $z;
    }
    method paint_1($graphics is copy) {
        self.org::allbinary::game::layer::CollidableCompositeLayer::paint_1($graphics);
    }
    method damage_2($damage is copy, $damageType is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method getDamage_1($damageType is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method isDestroyed_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method getGroupInterface_0() {
        return $!jf_groupInterface;
    }
    method setGroupInterface_1($teamInterface is copy) {
        $!jf_groupInterface = $teamInterface;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        $!jf_allBinaryGameLayerManagerP = $allBinaryGameLayerManager;
        if ((!($!jf_allBinaryGameLayerManagerP).defined)) {
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
        }
    }
    method isReadyForExplosion_0() {
        return $!jf_readyForExplosion;
    }
    method setReadyForExplosion_1($isReadyForExplosion is copy) {
        $!jf_readyForExplosion = $isReadyForExplosion;
    }
    method getInitWidth_0() {
        return $!jf_initWidth;
    }
    method getInitHeight_0() {
        return $!jf_initHeight;
    }
    method getInitX_0() {
        return $!jf_initX;
    }
    method getInitY_0() {
        return $!jf_initY;
    }
    method up_0() {
    }
    method down_0() {
    }
    method right_0() {
    }
    method left_0() {
    }
    method strafeLeft_0() {
    }
    method strafeRight_0() {
    }
    method fire_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method special1_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method special2_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method special3_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method special4_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method special5_2($layerManager is copy, $gameKeyEvent is copy) {
    }
    method upAnalog_1($yAnalogValue is copy) {
    }
    method downAnalog_1($yAnalogValue is copy) {
    }
    method rightAnalog_1($xAnalogValue is copy) {
    }
    method leftAnalog_1($xAnalogValue is copy) {
    }
    method rightTrigger_3($layerManager is copy, $gameKeyEvent is copy, $xAnalogValue is copy) {
    }
    method leftTrigger_3($layerManager is copy, $gameKeyEvent is copy, $xAnalogValue is copy) {
    }
    method onDestroyed_1($destroyedEvent is copy) {
    }
    method getPickupBehavior_0() {
        return $!jf_pickupBehavior;
    }
    method setPickupBehavior_1($pickupBehavior is copy) {
        $!jf_pickupBehavior = $pickupBehavior;
    }
    method addPart_1($pickedUpLayerInterfaceFactoryInterface is copy) {
    }
    method setPartInterfaceArray_1($partInterfaceArray is copy) {
        $!jf_partInterfaceArrayP = $partInterfaceArray;
    }
    method getPartInterfaceArray_0() {
        return $!jf_partInterfaceArrayP;
    }
    method toStringAppend_1($stringBuffer is copy) {
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $positionStrings = JR.c('org::allbinary::math::PositionStrings').getInstance_0();
        self.org::allbinary::game::layer::CollidableCompositeLayer::toStringAppend_1($stringBuffer);
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        my $groupInterfaceArray = self.getGroupInterface_0();
        my $size = $groupInterfaceArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $stringBuffer.append_1($groupInterfaceArray[$index].toString_0());
            $stringBuffer.append_1($commonSeps.jf_COMMA);
        }
        }
        my $pickupBehavior = self.getPickupBehavior_0();
        if ((($pickupBehavior).defined)) {
            $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
            $stringBuffer.append_1($pickupBehavior.toString_0());
        }
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1($jsf_CollidableDestroyableDamageableLayer__READYFOREXPLOSION);
        $stringBuffer.appendboolean_1($!jf_readyForExplosion);
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1(self.jf_commonStrings.jf_INIT);
        $stringBuffer.append_1($commonSeps.jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_X_LABEL);
        $stringBuffer.appendint_1($!jf_initX);
        $stringBuffer.append_1($positionStrings.jf_Y_LABEL);
        $stringBuffer.appendint_1($!jf_initX);
        $stringBuffer.append_1($positionStrings.jf_Z_LABEL);
        $stringBuffer.appendint_1($!jf_initZ);
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        self.toStringAppend_1($stringBuffer);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer', org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer);

