# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LevelLayersFinder;
my $jsf_LevelLayersFinder__instance = Any;

class org::allbinary::game::layer::LevelLayersFinder is java::lang::Object {
    has $.jf_enumerationUtil is rw = Any;

    submethod TWEAK() { $jci_LevelLayersFinder or org::allbinary::game::layer::LevelLayersFinder.jclinit; }

    method jclinit() {
        return if $jci_LevelLayersFinder;
        $jci_LevelLayersFinder = True;
        $jsf_LevelLayersFinder__instance = JR.c('org::allbinary::game::layer::LevelLayersFinder').new.jinit_LevelLayersFinder_0();
    }
    method jsget_instance() is rw { $jci_LevelLayersFinder or org::allbinary::game::layer::LevelLayersFinder.jclinit; $jsf_LevelLayersFinder__instance }

    method initFields_LevelLayersFinder() {
        $!jf_enumerationUtil = JR.c('org::allbinary::util::EnumerationUtil').getInstance_0();
        self;
    }

    method jinit_LevelLayersFinder_0() {
        self.jinit_Object_0();
        self.initFields_LevelLayersFinder();
        self;
    }
    method getInstance_0() {
        $jci_LevelLayersFinder or org::allbinary::game::layer::LevelLayersFinder.jclinit;
        return $jsf_LevelLayersFinder__instance;
    }
    method get_1($hashtable is copy) {
        my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $enumeration = $hashtable.keys_0();
        my $layerHashtableCanBeNull = Any;
        my $integerCanBeNull = Any;
        my $cachedIntegerCanBeNull = Any;
        while ($!jf_enumerationUtil.hasMoreElements_1($enumeration)) {
            $layerHashtableCanBeNull = $hashtable.get_1($!jf_enumerationUtil.nextElement_1($enumeration));
            $integerCanBeNull = $layerHashtableCanBeNull.get_1(JR.c('org::allbinary::layer::Layer').jsget_ID);
            $cachedIntegerCanBeNull = $smallIntegerSingletonFactory.getAt_1($integerCanBeNull.intValue_0());
            if ((!$list.contains_1($cachedIntegerCanBeNull))) {
                $list.add_1($cachedIntegerCanBeNull);
            }
        }
        return $list;
    }
}


JR.register('org::allbinary::game::layer::LevelLayersFinder', org::allbinary::game::layer::LevelLayersFinder);

