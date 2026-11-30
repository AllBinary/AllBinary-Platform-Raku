# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.weapon.mine
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::resources::BasicGameResources;
my $jci_MineWeaponResources;
my $jsf_MineWeaponResources__instance = Any;

class org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources is org::allbinary::game::layer::resources::BasicGameResources {
    has $.jf_DROP_TEXT_RESOURCE is rw = Any;
    has $.jf_DROP_RESOURCE is rw = Any;
    has $.jf_DROP_ICON_RESOURCE is rw = Any;

    submethod TWEAK() { $jci_MineWeaponResources or org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources.jclinit; }

    method jclinit() {
        return if $jci_MineWeaponResources;
        $jci_MineWeaponResources = True;
        org::allbinary::game::layer::resources::BasicGameResources.jclinit;
        $jsf_MineWeaponResources__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_MineWeaponResources or org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources.jclinit; $jsf_MineWeaponResources__instance }

    method initFields_MineWeaponResources() {
        $!jf_DROP_TEXT_RESOURCE = '/mine_drop_text_20_by_20.png';
        $!jf_DROP_RESOURCE = '/mine_drop_20_by_20.png';
        $!jf_DROP_ICON_RESOURCE = '/mine_drop_icon_20_by_20.png';
        self;
    }
    method getInstance_0() {
        $jci_MineWeaponResources or org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources.jclinit;
        if ((JR.same($jsf_MineWeaponResources__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_MineWeaponResources__instance = JR.c('org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources').new.jinit_MineWeaponResources_0();
        }
        return $jsf_MineWeaponResources__instance;
    }
    method jinit_MineWeaponResources_0() {
        self.jinit_BasicGameResources_0();
        self.initFields_MineWeaponResources();
        my $ROOT = '/mine';
        my $SMALL = '_20_by_20.png';
        my $MEDIUM = $SMALL;
        my $SIZE_FOUR = $SMALL;
        my $SIZE_FIVE = $SMALL;
        my $SIZE_SIX = $SMALL;
        my $SIZE = [$SMALL, $MEDIUM, $SIZE_FOUR, $SIZE_FIVE, $SIZE_SIX,];
        self.org::allbinary::game::layer::resources::BasicGameResources::init_2($ROOT, $SIZE);
        self;
    }
}


JR.register('org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources', org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources);

