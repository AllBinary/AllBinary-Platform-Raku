# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_RTSFormInput;

class org::allbinary::game::input::form::RTSFormInput is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_groupCommonFactory is rw = Any;
    has $.jf_hashtable is rw = Any;
    has $.jf_newUnconstructedRTSLayerInterfaceArray is rw = Any;
    has $.jf_groupInterfaceArray is rw = Any;
    has $.jf_selectedGeographicCellPosition is rw = Any;
    has $.jf_stickyItemSelected is rw = False;
    has $.jf_selectedStickyItemIndex is rw = 0;
    has $.jf_selectedStickyItem is rw = Any;

    submethod TWEAK() { $jci_RTSFormInput or org::allbinary::game::input::form::RTSFormInput.jclinit; }

    method jclinit() {
        return if $jci_RTSFormInput;
        $jci_RTSFormInput = True;
    }

    method initFields_RTSFormInput() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_groupCommonFactory = JR.c('org::allbinary::game::identification::GroupCommonFactory').getInstance_0();
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        $!jf_newUnconstructedRTSLayerInterfaceArray = JR.newArray(7, Any);
        $!jf_selectedGeographicCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $!jf_selectedStickyItem = JR.c('org::allbinary::graphics::form::item::ABCustomItem').getNullInstance_0();
        self;
    }
    method jinit_RTSFormInput_1($groupInterfaceArray is copy) {
        self.jinit_Object_0();
        self.initFields_RTSFormInput();
        my $size = $!jf_newUnconstructedRTSLayerInterfaceArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_newUnconstructedRTSLayerInterfaceArray[$index] = JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0();
        }
        }
        $!jf_groupInterfaceArray = $groupInterfaceArray;
        $!jf_hashtable.put_2(JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_NAME, JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_DOWN);
        if ((($groupInterfaceArray).defined)) {
            $!jf_hashtable.put_2($!jf_groupCommonFactory.jf_ID, $groupInterfaceArray);
        }
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
    }
    method processAtPoint_4($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $point is copy) {
        my $index = self.getIndexAt_2($rtsPlayerLayerInterface, $point);
        if (($index < 0)) {
            return;
        }
        my $scrollSelectionForm = $rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0();
        my $item = $scrollSelectionForm.get_1($index);
        if ((!($item).defined)) {
            return;
        }
        self.processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index);
    }
    method process_1($layerManager is copy) {
        self.setAllBinaryGameLayerManager_1($layerManager);
    }
    method processGameSpecific_5($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $item is copy, $index is copy) {
    }
    method processSticky_4($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $point is copy) {
        my $index = self.getIndexAt_2($rtsPlayerLayerInterface, $point);
        if (($index < 0)) {
            return False;
        }
        my $scrollSelectionForm = $rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0();
        my $item = $scrollSelectionForm.get_1($index);
        if ((!($item).defined)) {
            return False;
        }
        self.processStickyGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index);
        return True;
    }
    method processStickyGameSpecific_5($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $item is copy, $index is copy) {
    }
    method getItemAt_2($rtsPlayerLayerInterface is copy, $point is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Point: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($point)).toString_0(), self, 'getItemAt');
        my $scrollSelectionForm = $rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0();
        return $scrollSelectionForm.getSelectedItem_1($point);
    }
    method getIndexAt_2($rtsPlayerLayerInterface is copy, $point is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Point: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($point)).toString_0(), self, 'getItemAt');
        my $scrollSelectionForm = $rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0();
        return $scrollSelectionForm.getSelectedIndexForPoint_1($point);
    }
    method getInstance_3($layerManager is copy, $aItem is copy, $geographicMapCellPosition is copy) {
        my $item = $aItem;
        my $layerInterfaceFactoryInterface = $item.getLayerInterfaceFactoryInterface_0();
        my $cellPoint = $geographicMapCellPosition.getPoint_0();
        if ((($layerInterfaceFactoryInterface).defined)) {
            $!jf_hashtable.put_2(JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').jsget_ID, $layerManager);
            return $layerInterfaceFactoryInterface.getNextInstance_4(self.getHashtable_0(), $cellPoint.getX_0(), $cellPoint.getY_0(), $cellPoint.getZ_0());
        }
        return JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0();
    }
    method getSelectedGeographicCellPosition_0() {
        return $!jf_selectedGeographicCellPosition;
    }
    method setSelectedGeographicCellPosition_1($selectedGeographicCellPosition is copy) {
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Selected GeographicMapCellPosition: ').append_1($selectedGeographicCellPosition.toString_0()).toString_0(), self, 'setSelectedGeographicCellPosition');
        $!jf_selectedGeographicCellPosition = $selectedGeographicCellPosition;
    }
    method isStickyItemSelected_0() {
        return $!jf_stickyItemSelected;
    }
    method setStickyItemSelected_1($stickyItemSelected is copy) {
        $!jf_stickyItemSelected = $stickyItemSelected;
    }
    method getSelectedStickyItem_0() {
        return $!jf_selectedStickyItem;
    }
    method setSelectedStickyItem_1($selectedStickyItem is copy) {
        $!jf_selectedStickyItem = $selectedStickyItem;
    }
    method getSelectedStickyItemIndex_0() {
        return $!jf_selectedStickyItemIndex;
    }
    method setSelectedStickyItemIndex_1($selectedStickyItemIndex is copy) {
        $!jf_selectedStickyItemIndex = $selectedStickyItemIndex;
    }
    method getHashtable_0() {
        return $!jf_hashtable;
    }
}


JR.register('org::allbinary::game::input::form::RTSFormInput', org::allbinary::game::input::form::RTSFormInput);

