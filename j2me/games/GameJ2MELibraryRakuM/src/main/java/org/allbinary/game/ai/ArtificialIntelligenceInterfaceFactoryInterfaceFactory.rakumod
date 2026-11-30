# Generated Code Do Not Modify
# package org.allbinary.game.ai
use v6.d;
need JR;
need java::lang::Object;
my $jci_ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
my $jsf_ArtificialIntelligenceInterfaceFactoryInterfaceFactory__SINGLETON = Any;

class org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory is java::lang::Object {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_ArtificialIntelligenceInterfaceFactoryInterfaceFactory or org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
        $jci_ArtificialIntelligenceInterfaceFactoryInterfaceFactory = True;
        $jsf_ArtificialIntelligenceInterfaceFactoryInterfaceFactory__SINGLETON = JR.c('org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory').new.jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_ArtificialIntelligenceInterfaceFactoryInterfaceFactory or org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinit; $jsf_ArtificialIntelligenceInterfaceFactoryInterfaceFactory__SINGLETON }

    method initFields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
        self;
    }

    method jinit_ArtificialIntelligenceInterfaceFactoryInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory();
        self;
    }
    method clear_0() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
    }
    method getInstance_0() {
        $jci_ArtificialIntelligenceInterfaceFactoryInterfaceFactory or org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jclinit;
        return $jsf_ArtificialIntelligenceInterfaceFactoryInterfaceFactory__SINGLETON;
    }
    method getInstanceFromCollection_1($hashtable is copy) {
        my $typeInteger = $hashtable.get_1(JR.c('org::allbinary::game::ai::BasicAI').jsget_ID);
        my $type = $typeInteger.intValue_0();
        my $artificialIntelligenceInterfaceFactoryInterface = $!jf_list.jf_objectArray[JR.i32($type - 1)];
        return $artificialIntelligenceInterfaceFactoryInterface;
    }
    method add_1($artificialIntelligenceInterfaceFactoryInterface is copy) {
        $!jf_list.add_1($artificialIntelligenceInterfaceFactoryInterface);
    }
}


JR.register('org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory', org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory);

