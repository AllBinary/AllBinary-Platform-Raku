# Generated Code Do Not Modify
# package org.allbinary.game.input.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::form::RTSFormInput;
my $jci_CompositeRTSFormInput;

class org::allbinary::game::input::form::CompositeRTSFormInput is org::allbinary::game::input::form::RTSFormInput {
    has $.jf_rtsFormInputArray is rw = Any;
    has $.jf_itemIndex is rw = Any;
    has $.jf_isPrimaryWaypointCreator is rw = False;

    submethod TWEAK() { $jci_CompositeRTSFormInput or org::allbinary::game::input::form::CompositeRTSFormInput.jclinit; }

    method jclinit() {
        return if $jci_CompositeRTSFormInput;
        $jci_CompositeRTSFormInput = True;
        org::allbinary::game::input::form::RTSFormInput.jclinit;
    }

    method initFields_CompositeRTSFormInput() {
        self;
    }
    method jinit_CompositeRTSFormInput_3($groupInterface is copy, $isPrimaryWaypointCreator is copy, $itemIndex is copy) {
        self.jinit_RTSFormInput_1($groupInterface);
        self.initFields_CompositeRTSFormInput();
        $!jf_itemIndex = $itemIndex;
        $!jf_isPrimaryWaypointCreator = $isPrimaryWaypointCreator;
        $!jf_rtsFormInputArray = JR.newArray(2, Any);
        $!jf_rtsFormInputArray[0] = JR.c('org::allbinary::game::input::form::WaypointRTSFormInput').new.jinit_WaypointRTSFormInput_2(self.jf_groupInterfaceArray, $isPrimaryWaypointCreator);
        $!jf_rtsFormInputArray[1] = JR.c('org::allbinary::game::input::form::UnitRTSFormInput').new.jinit_UnitRTSFormInput_1(self.jf_groupInterfaceArray);
        self;
    }
    method setAllBinaryGameLayerManager_1($allBinaryGameLayerManager is copy) {
        self.org::allbinary::game::input::form::RTSFormInput::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
        my $size = $!jf_rtsFormInputArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_rtsFormInputArray[$index].setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        }
        }
    }
    method processAtPoint_4($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $point is copy) {
        my $scrollSelectionForm = $rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0();
        my $index = $scrollSelectionForm.getSelectedIndexForPoint_1($point);
        if ((self.isStickyItemSelected_0() && (JR.same($associatedRtsLayer, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0())))) {
            if ((self.getSelectedStickyItemIndex_0() <= $!jf_itemIndex[0])) {
                $!jf_rtsFormInputArray[0].processAtPoint_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point);
            }
        } elsif (($index > $!jf_itemIndex[0])) {
            $!jf_rtsFormInputArray[1].processAtPoint_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point);
        }
    }
    method processGameSpecific_5($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $item is copy, $index is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self.jf_logUtil.putF_3((JR.s((JR.s((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_INDEX_LABEL) ~ JR.str($index))) ~ JR.s(' > '))) ~ JR.str($!jf_itemIndex[0])), self, $commonStrings.jf_PROCESS);
        if ((self.isStickyItemSelected_0() && (JR.same($associatedRtsLayer, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0())))) {
            if ((self.getSelectedStickyItemIndex_0() <= $!jf_itemIndex[0])) {
                $!jf_rtsFormInputArray[0].processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index);
            }
        } elsif (($index > $!jf_itemIndex[0])) {
            $!jf_rtsFormInputArray[1].processGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index);
        }
    }
    method processSticky_4($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $point is copy) {
        return $!jf_rtsFormInputArray[0].processSticky_4($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $point);
    }
    method processStickyGameSpecific_5($associatedRtsLayer is copy, $rtsPlayerLayerInterface is copy, $layerManager is copy, $item is copy, $index is copy) {
        $!jf_rtsFormInputArray[0].processStickyGameSpecific_5($associatedRtsLayer, $rtsPlayerLayerInterface, $layerManager, $item, $index);
    }
    method getSelectedStickyItemIndex_0() {
        return $!jf_rtsFormInputArray[0].getSelectedStickyItemIndex_0();
    }
    method isStickyItemSelected_0() {
        return $!jf_rtsFormInputArray[0].isStickyItemSelected_0();
    }
    method setStickyItemSelected_1($stickyItemSelected is copy) {
        $!jf_rtsFormInputArray[0].setStickyItemSelected_1($stickyItemSelected);
    }
    method getSelectedStickyItem_0() {
        return $!jf_rtsFormInputArray[0].getSelectedStickyItem_0();
    }
    method setSelectedStickyItem_1($selectedStickyItem is copy) {
        $!jf_rtsFormInputArray[0].setSelectedStickyItem_1($selectedStickyItem);
    }
}


JR.register('org::allbinary::game::input::form::CompositeRTSFormInput', org::allbinary::game::input::form::CompositeRTSFormInput);

