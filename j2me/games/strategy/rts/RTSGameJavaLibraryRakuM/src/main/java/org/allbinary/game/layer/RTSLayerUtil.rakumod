# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_RTSLayerUtil;
my $jsf_RTSLayerUtil__instance = Any;

class org::allbinary::game::layer::RTSLayerUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_groupCommonFactory is rw = Any;
    has $.jf_MAX_RELOAD_TIME is rw = 0;

    submethod TWEAK() { $jci_RTSLayerUtil or org::allbinary::game::layer::RTSLayerUtil.jclinit; }

    method jclinit() {
        return if $jci_RTSLayerUtil;
        $jci_RTSLayerUtil = True;
        $jsf_RTSLayerUtil__instance = JR.c('org::allbinary::game::layer::RTSLayerUtil').new.jinit_RTSLayerUtil_0();
    }
    method jsget_instance() is rw { $jci_RTSLayerUtil or org::allbinary::game::layer::RTSLayerUtil.jclinit; $jsf_RTSLayerUtil__instance }

    method initFields_RTSLayerUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_groupCommonFactory = JR.c('org::allbinary::game::identification::GroupCommonFactory').getInstance_0();
        $!jf_MAX_RELOAD_TIME = JR.ldiv(JR.c('java::lang::Integer').jsget_MAX_VALUE, 100000);
        self;
    }

    method jinit_RTSLayerUtil_0() {
        self.jinit_Object_0();
        self.initFields_RTSLayerUtil();
        self;
    }
    method getInstance_0() {
        $jci_RTSLayerUtil or org::allbinary::game::layer::RTSLayerUtil.jclinit;
        return $jsf_RTSLayerUtil__instance;
    }
    method createWeaponProperties_3($weaponProperties is copy, $currentLevel is copy, $lastLevel is copy) {
        my $reloadTime = $weaponProperties.getReloadTime_0();
        if (($lastLevel > $currentLevel)) {
            $reloadTime = JR.i64($reloadTime + 50);
        } elsif (($lastLevel < $currentLevel)) {
            $reloadTime = JR.i64($reloadTime - 50);
        }
        my $newWeaponProperties = JR.c('org::allbinary::game::combat::weapon::WeaponProperties').new.jinit_WeaponProperties_5($reloadTime, $weaponProperties.getTargetingTime_0(), $weaponProperties.getSpeed_0().getUnscaled_0(), JR.i32(JR.idiv($weaponProperties.getDamage_0(), $lastLevel) * $currentLevel), $weaponProperties.getDissipation_0());
        return $newWeaponProperties;
    }
    method downgrade_1($rtsLayer is copy) {
        $rtsLayer.setLevel_1(JR.i32($rtsLayer.getLevel_0() - 1));
        my $partInterfaceArray = $rtsLayer.getPartInterfaceArray_0();
        my $size = $partInterfaceArray.elems;
        my $partInterface = Any;
        {
            my $index = $size;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $partInterface = $partInterfaceArray[$index];
            $partInterface.setWeaponProperties_1(self.createWeaponProperties_3($partInterface.getWeaponProperties_0(), $rtsLayer.getLevel_0(), JR.i32($rtsLayer.getLevel_0() + 1)));
        }
        }
        $rtsLayer.select_0();
    }
    method upgrade_1($rtsLayer is copy) {
        $rtsLayer.setLevel_1(JR.i32($rtsLayer.getLevel_0() + 1));
        my $partInterfaceArray = $rtsLayer.getPartInterfaceArray_0();
        my $size = $partInterfaceArray.elems;
        my $partInterface = Any;
        {
            my $index = $size;
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            $partInterface = $partInterfaceArray[$index];
            $partInterface.setWeaponProperties_1(self.createWeaponProperties_3($partInterface.getWeaponProperties_0(), $rtsLayer.getLevel_0(), JR.i32($rtsLayer.getLevel_0() - 1)));
        }
        }
        $rtsLayer.select_0();
    }
    method getCostExponential_1($cost is copy) {
        return (JR.ldiv((JR.i64(JR.i64($cost * $cost) * $cost)), (JR.i64($cost * 1000))));
    }
    method getWeaponPropertiesCost_1($weaponProperties is copy) {
        my $cost = (JR.i64(JR.i32($weaponProperties.getDamage_0() + $weaponProperties.getRange_0()) + (JR.lshr((JR.ldiv($!jf_MAX_RELOAD_TIME, $weaponProperties.getReloadTime_0())), 1))));
        $cost = self.getCostExponential_1($cost);
        return JR.i32($cost);
    }
    method getCost_1($rtsLayer is copy) {
        my $total = 0;
        my $partInterfaceArray = $rtsLayer.getPartInterfaceArray_0();
        my $size = $partInterfaceArray.elems;
        my $partInterface = Any;
        my $weaponProperties = Any;
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $partInterface = $partInterfaceArray[$index];
            $weaponProperties = $partInterface.getWeaponProperties_0();
            $total = JR.i32($total + self.getWeaponPropertiesCost_1($weaponProperties));
        }
        }
        return $total;
    }
    method getDowngradeCost_1($rtsLayer is copy) {
        my $partInterfaceArray = $rtsLayer.getPartInterfaceArray_0();
        my $size = $partInterfaceArray.elems;
        my $downgradeCost = 0;
        my $partInterface = Any;
        my $weaponProperties = Any;
        my $downgradeWeaponCost = 0;
        my $currentWeaponCost = 0;
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $partInterface = $partInterfaceArray[$index];
            $weaponProperties = $partInterface.getWeaponProperties_0();
            $downgradeWeaponCost = self.getWeaponPropertiesCost_1(self.createWeaponProperties_3($weaponProperties, JR.i32($rtsLayer.getLevel_0() - 1), $rtsLayer.getLevel_0()));
            $currentWeaponCost = self.getWeaponPropertiesCost_1($weaponProperties);
            $downgradeCost = JR.i32($downgradeCost + (JR.i32($currentWeaponCost - $downgradeWeaponCost)));
        }
        }
        $downgradeCost = JR.idiv(JR.i32($downgradeCost * 9), 10);
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Total Cost: ').appendint_1($downgradeCost).toString_0(), self, 'getDowngradeCost');
        return $downgradeCost;
    }
    method getUpgradeCost_1($rtsLayer is copy) {
        my $upgradeCost = 0;
        my $partInterfaceArray = $rtsLayer.getPartInterfaceArray_0();
        my $size = $partInterfaceArray.elems;
        my $partInterface = Any;
        my $weaponProperties = Any;
        my $upgradedWeaponCost = 0;
        my $currentWeaponCost = 0;
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $partInterface = $partInterfaceArray[$index];
            $weaponProperties = $partInterface.getWeaponProperties_0();
            $upgradedWeaponCost = self.getWeaponPropertiesCost_1(self.createWeaponProperties_3($weaponProperties, JR.i32($rtsLayer.getLevel_0() + 1), $rtsLayer.getLevel_0()));
            $currentWeaponCost = self.getWeaponPropertiesCost_1($weaponProperties);
            $upgradeCost = JR.i32($upgradeCost + (JR.i32($upgradedWeaponCost - $currentWeaponCost)));
        }
        }
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Total Cost: ').appendint_1($upgradeCost).toString_0(), self, 'getUpgradeCost');
        return $upgradeCost;
    }
    method destroyAndClear_1($list is copy) {
        my $rtsLayer = Any;
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $rtsLayer = $list.get_1($index);
            $rtsLayer.setDestroyed_1(True);
        }
        }
        $list.clear_0();
    }
    method createFakeRTSLayerHashtable_1($baseRaceTrackGeographicMap is copy) {
        my $hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        my $layerManager = JR.c('org::allbinary::game::layer::FakeLayerManager').new.jinit_FakeLayerManager_1(JR.c('org::allbinary::game::GameInfo').jsget_NONE);
        $layerManager.setGeographicMapInterface_1([$baseRaceTrackGeographicMap,]);
        $hashtable.put_2(JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').jsget_ID, $layerManager);
        $hashtable.put_2(JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_NAME, JR.c('org::allbinary::direction::DirectionFactory').getInstance_0().jf_LEFT);
        $hashtable.put_2($!jf_groupCommonFactory.jf_ID, JR.c('org::allbinary::game::identification::BasicGroupFactory').getInstance_0().jf_NONE_ARRAY);
        return $hashtable;
    }
}


JR.register('org::allbinary::game::layer::RTSLayerUtil', org::allbinary::game::layer::RTSLayerUtil);

