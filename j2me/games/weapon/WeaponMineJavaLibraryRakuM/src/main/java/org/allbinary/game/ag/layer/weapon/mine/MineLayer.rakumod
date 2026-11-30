# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.weapon.mine
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::weapon::SimpleWeaponLayer;
my $jci_MineLayer;
my $jsf_MineLayer__NAME = 'MineLayer';

class org::allbinary::game::ag::layer::weapon::mine::MineLayer is org::allbinary::game::layer::weapon::SimpleWeaponLayer {
    has $.jf_viewPositionEventHandler is rw = Any;

    submethod TWEAK() { $jci_MineLayer or org::allbinary::game::ag::layer::weapon::mine::MineLayer.jclinit; }

    method jclinit() {
        return if $jci_MineLayer;
        $jci_MineLayer = True;
        org::allbinary::game::layer::weapon::SimpleWeaponLayer.jclinit;
    }
    method jsget_NAME() is rw { $jci_MineLayer or org::allbinary::game::ag::layer::weapon::mine::MineLayer.jclinit; $jsf_MineLayer__NAME }

    method initFields_MineLayer() {
        $!jf_viewPositionEventHandler = JR.c('org::allbinary::view::event::ViewPositionEventHandler').getInstance_0();
        self;
    }
    method jinit_MineLayer_1($viewPosition is copy) {
        self.jinit_SimpleWeaponLayer_8($jsf_MineLayer__NAME, JR.c('org::allbinary::game::multiplayer::layer::RemoteInfo').jsget_REMOTE_INFO, JR.i32(-1), JR.c('org::allbinary::physics::movement::NoMovementFactory').getInstance_0().getMovmentInstance_0(), JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1(JR.c('org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources').getInstance_0().jf_RESOURCE).getInstance_1(0), JR.c('org::allbinary::game::layer::weapon::SimpleWeaponLayer').createDestroyed_0(), JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, 10, 10), $viewPosition);
        self.initFields_MineLayer();
        self;
    }
    method initXYZ_3($x is copy, $y is copy, $z is copy) {
        self.setPosition_3(JR.i32($x + 5), JR.i32($y + 5), $z);
        $!jf_viewPositionEventHandler.addListener_1(self);
        JR.c('org::allbinary::media::audio::SecondaryPlayerQueueFactory').getInstance_0().add_1(JR.c('org::allbinary::ag::weapon::media::audio::DropWeaponSound').getInstance_0());
    }
    method damage_2($damage is copy, $damageType is copy) {
        self.jf_totalDamage = JR.i32(self.getInitDamage_0() + 1);
    }
    method getDamage_1($damageType is copy) {
        self.org::allbinary::game::layer::weapon::SimpleWeaponLayer::getDamage_1($damageType);
        return self.getInitDamage_0();
    }
    method setDestroyed_1($destroyed is copy) {
        self.org::allbinary::game::layer::weapon::SimpleWeaponLayer::setDestroyed_1($destroyed);
        if (self.isDestroyed_0()) {
            $!jf_viewPositionEventHandler.removeListener_1(self);
        }
    }
}


JR.register('org::allbinary::game::ag::layer::weapon::mine::MineLayer', org::allbinary::game::ag::layer::weapon::mine::MineLayer);

