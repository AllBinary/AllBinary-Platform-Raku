# Generated Code Do Not Modify
# package org.allbinary.animation.resource
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface;
need org::allbinary::game::resource::RectangleResourceFactoryInterface;
need org::allbinary::game::configuration::feature::GameFeatureControlledInterface;
my $jci_FeatureResourceAnimationInterfaceFactoryInterface;

role org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface does org::allbinary::animation::resource::ResourceAnimationInterfaceFactoryInterface does org::allbinary::game::resource::RectangleResourceFactoryInterface does org::allbinary::game::configuration::feature::GameFeatureControlledInterface {
}

class org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_FeatureResourceAnimationInterfaceFactoryInterface;
        $jci_FeatureResourceAnimationInterfaceFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface', org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface);
JR.register('org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface_jstatics', org::allbinary::animation::resource::FeatureResourceAnimationInterfaceFactoryInterface_jstatics);
#jdeclare: getHashtable_0

