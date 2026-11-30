# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::layer::SpriteFactoryInterface;
my $jci_SpriteFactory;
my $jsf_SpriteFactory__instance = Any;

class org::allbinary::game::layer::SpriteFactory is java::lang::Object does org::allbinary::game::layer::SpriteFactoryInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_SpriteFactory or org::allbinary::game::layer::SpriteFactory.jclinit; }

    method jclinit() {
        return if $jci_SpriteFactory;
        $jci_SpriteFactory = True;
        $jsf_SpriteFactory__instance = JR.c('org::allbinary::game::layer::SpriteFactory').new.jinit_SpriteFactory_0();
    }
    method jsget_instance() is rw { $jci_SpriteFactory or org::allbinary::game::layer::SpriteFactory.jclinit; $jsf_SpriteFactory__instance }

    method initFields_SpriteFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_SpriteFactory_0() {
        self.jinit_Object_0();
        self.initFields_SpriteFactory();
        self;
    }
    method getInstance_0() {
        $jci_SpriteFactory or org::allbinary::game::layer::SpriteFactory.jclinit;
        return $jsf_SpriteFactory__instance;
    }
    method createSprite_3($image is copy, $frameWidth is copy, $frameHeight is copy) {
        return JR.c('javax::microedition::lcdui::game::Sprite').new.jinit_Sprite_5($image, $frameWidth, $frameHeight, JR.idiv($image.getWidth_0(), $frameWidth), JR.idiv($image.getHeight_0(), $frameHeight));
    }
}


JR.register('org::allbinary::game::layer::SpriteFactory', org::allbinary::game::layer::SpriteFactory);

