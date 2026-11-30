# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai.scroller
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::ai::BasicAI;
my $jci_FlockingAI;

class org::allbinary::game::ag::ai::scroller::FlockingAI is org::allbinary::game::ai::BasicAI {
    has $.jf_allowedDistance is rw = 0;

    submethod TWEAK() { $jci_FlockingAI or org::allbinary::game::ag::ai::scroller::FlockingAI.jclinit; }

    method jclinit() {
        return if $jci_FlockingAI;
        $jci_FlockingAI = True;
        org::allbinary::game::ai::BasicAI.jclinit;
    }

    method initFields_FlockingAI() {
        self;
    }
    method jinit_FlockingAI_3($hashtable is copy, $ownerLayerInterface is copy, $gameInput is copy) {
        self.jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        self.initFields_FlockingAI();
        my $allowedDistance = $hashtable.get_1(JR.c('org::allbinary::game::ag::ai::scroller::BasePatrolAI').jsget_MAX_DISTANCE);
        $!jf_allowedDistance = $allowedDistance.intValue_0();
        self;
    }
    method processAI_1($allBinaryLayerManager is copy) {
        my $maxDistance = 0;
        my $farAllbinaryLayer = JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER;
        my $groupLayerManagerListener = JR.c('org::allbinary::game::layer::identification::GroupLayerManagerListener').getInstance_0();
        my $list = $groupLayerManagerListener.getList_1(JR.c('org::allbinary::game::identification::BasicGroupFactory').getInstance_0().jf_ENEMY);
        my $size = $list.size_0();
        my $allBinaryLayer = Any;
        my $ownerLayerInterface = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $allBinaryLayer = $list.get_1($index);
            if (($allBinaryLayer.getType_0() != JR.c('org::allbinary::game::layer::weapon::WeaponLayer').getStaticType_0())) {
                my $distance = self.getXYDistance_1($allBinaryLayer);
                if (($distance > $maxDistance)) {
                    $maxDistance = $distance;
                    $farAllbinaryLayer = $allBinaryLayer;
                    if (($distance > $!jf_allowedDistance)) {
                        last;
                    }
                }
            }
        }
        }
        if (($maxDistance > $!jf_allowedDistance)) {
            if ((!JR.same($farAllbinaryLayer, JR.c('org::allbinary::layer::AllBinaryLayer').jsget_NULL_ALLBINARY_LAYER))) {
                $ownerLayerInterface = self.getOwnerLayerInterface_0();
                if (($farAllbinaryLayer.getXP_0() < $ownerLayerInterface.getXP_0())) {
                    self.processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT);
                } elsif (($farAllbinaryLayer.getXP_0() > $ownerLayerInterface.getXP_0())) {
                    self.processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT);
                } elsif (($farAllbinaryLayer.getYP_0() > $ownerLayerInterface.getYP_0())) {
                    self.processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_UP);
                } elsif (($farAllbinaryLayer.getYP_0() < $ownerLayerInterface.getYP_0())) {
                    self.processKeyAI_1(JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN);
                }
            }
        }
    }
    method getXYDistance_1($allBinaryLayer is copy) {
        my $ownerLayerInterface = self.getOwnerLayerInterface_0();
        my $xTotalDistance = JR.i32((JR.i32($allBinaryLayer.getXP_0() + $allBinaryLayer.getHalfWidth_0())) - (JR.i32($ownerLayerInterface.getXP_0() + $ownerLayerInterface.getHalfWidth_0())));
        my $yTotalDistance = JR.i32((JR.i32($allBinaryLayer.getYP_0() + $allBinaryLayer.getHalfHeight_0())) - (JR.i32($ownerLayerInterface.getYP_0() + $ownerLayerInterface.getHalfHeight_0())));
        my $mathUtil = JR.c('org::allbinary::logic::math::MathUtil').getInstance_0();
        my $totalDistance = JR.i32($mathUtil.abs_1($xTotalDistance) + $mathUtil.abs_1($yTotalDistance));
        return $totalDistance;
    }
}


JR.register('org::allbinary::game::ag::ai::scroller::FlockingAI', org::allbinary::game::ag::ai::scroller::FlockingAI);

