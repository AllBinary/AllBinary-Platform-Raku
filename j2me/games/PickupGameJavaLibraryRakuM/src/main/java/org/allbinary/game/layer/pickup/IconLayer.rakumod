# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::layer::AllBinaryLayer;
my $jci_IconLayer;
my $jsf_IconLayer__NULL_ICON_LAYER = Any;

class org::allbinary::game::layer::pickup::IconLayer is org::allbinary::layer::AllBinaryLayer {
    has $.jf_animationInterface is rw = Any;

    submethod TWEAK() { $jci_IconLayer or org::allbinary::game::layer::pickup::IconLayer.jclinit; }

    method jclinit() {
        return if $jci_IconLayer;
        $jci_IconLayer = True;
        org::allbinary::layer::AllBinaryLayer.jclinit;
        $jsf_IconLayer__NULL_ICON_LAYER = JR.c('org::allbinary::game::layer::pickup::IconLayer').new.jinit_IconLayer_3(JR.c('org::allbinary::animation::NullAnimationFactory').getFactoryInstance_0().getInstance_1(0), 0, 0);
    }
    method jsget_NULL_ICON_LAYER() is rw { $jci_IconLayer or org::allbinary::game::layer::pickup::IconLayer.jclinit; $jsf_IconLayer__NULL_ICON_LAYER }

    method initFields_IconLayer() {
        self;
    }
    method jinit_IconLayer_3($animationInterface is copy, $width is copy, $height is copy) {
        self.jinit_AllBinaryLayer_3(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3(JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO, $width, $height), JR.c('org::allbinary::view::ViewPosition').getInstanceD_0());
        self.initFields_IconLayer();
        $!jf_animationInterface = $animationInterface;
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_animationInterface.paintXY_3($graphics, self.jf_x, self.jf_y);
    }
    method paintThreed_1($graphics is copy) {
        $!jf_animationInterface.paintThreedXYZ_4($graphics, self.jf_x, self.jf_y, self.jf_z);
    }
    method getAnimationInterface_0() {
        return $!jf_animationInterface;
    }
}


JR.register('org::allbinary::game::layer::pickup::IconLayer', org::allbinary::game::layer::pickup::IconLayer);

