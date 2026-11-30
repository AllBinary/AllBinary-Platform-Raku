# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::Visitor;
my $jci_SelectAdvancedRTSLayerVisitor;

class org::allbinary::game::input::SelectAdvancedRTSLayerVisitor is org::allbinary::logic::util::visitor::Visitor {
    has $.jf_selectedRTSLayersPlayerGameInput is rw = Any;

    submethod TWEAK() { $jci_SelectAdvancedRTSLayerVisitor or org::allbinary::game::input::SelectAdvancedRTSLayerVisitor.jclinit; }

    method jclinit() {
        return if $jci_SelectAdvancedRTSLayerVisitor;
        $jci_SelectAdvancedRTSLayerVisitor = True;
        org::allbinary::logic::util::visitor::Visitor.jclinit;
    }

    method initFields_SelectAdvancedRTSLayerVisitor() {
        self;
    }
    method jinit_SelectAdvancedRTSLayerVisitor_1($selectedRTSLayersPlayerGameInput is copy) {
        self.jinit_Visitor_0();
        self.initFields_SelectAdvancedRTSLayerVisitor();
        $!jf_selectedRTSLayersPlayerGameInput = $selectedRTSLayersPlayerGameInput;
        self;
    }
    method visit_1($anyType is copy) {
        my $selectedLayer = $anyType;
        if (((!JR.same($selectedLayer, JR.c('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer').getNullInstance_0())) && ($selectedLayer.getType_0() == JR.c('org::allbinary::game::layer::building::BuildingLayer').getStaticType_0()))) {
            my $rtsGameLayer = $selectedLayer;
            my $assignWaypointsUtil = JR.c('org::allbinary::game::input::form::AssignWaypointsUtil').getInstance_0();
            my $list = $!jf_selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList_0();
            my $currentRTSLayer = Any;
            my $unitLayer = Any;
            {
                my $index = JR.i32($list.size_0() - 1);
                loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
                $currentRTSLayer = $list.get_1($index);
                if (($currentRTSLayer.getType_0() == JR.c('org::allbinary::game::layer::unit::UnitLayer').getStaticType_0())) {
                    $unitLayer = $currentRTSLayer;
                    $unitLayer.setParentLayer_1($rtsGameLayer);
                    $assignWaypointsUtil.set_2($unitLayer, $rtsGameLayer);
                }
            }
            }
        }
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
}


JR.register('org::allbinary::game::input::SelectAdvancedRTSLayerVisitor', org::allbinary::game::input::SelectAdvancedRTSLayerVisitor);

