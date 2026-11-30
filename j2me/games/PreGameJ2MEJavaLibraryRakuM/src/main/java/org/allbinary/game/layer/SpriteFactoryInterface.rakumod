# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_SpriteFactoryInterface;

role org::allbinary::game::layer::SpriteFactoryInterface {
}

class org::allbinary::game::layer::SpriteFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_SpriteFactoryInterface;
        $jci_SpriteFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::game::layer::SpriteFactoryInterface', org::allbinary::game::layer::SpriteFactoryInterface);
JR.register('org::allbinary::game::layer::SpriteFactoryInterface_jstatics', org::allbinary::game::layer::SpriteFactoryInterface_jstatics);
#jdeclare: createSprite_3

