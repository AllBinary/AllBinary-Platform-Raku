# Generated Code Do Not Modify
# package org.allbinary.game.resource
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::resource::ResourceRelativeRelationshipFactoryInterface;
my $jci_ResourceRelativeRelationshipFactory;

class org::allbinary::game::resource::ResourceRelativeRelationshipFactory is java::lang::Object does org::allbinary::game::resource::ResourceRelativeRelationshipFactoryInterface {
    has $.jf_basicArrayListUtil is rw = Any;
    has $.jf_hashtable is rw = Any;
    has $.jf_initialized is rw = False;

    submethod TWEAK() { $jci_ResourceRelativeRelationshipFactory or org::allbinary::game::resource::ResourceRelativeRelationshipFactory.jclinit; }

    method jclinit() {
        return if $jci_ResourceRelativeRelationshipFactory;
        $jci_ResourceRelativeRelationshipFactory = True;
    }

    method initFields_ResourceRelativeRelationshipFactory() {
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }

    method jinit_ResourceRelativeRelationshipFactory_0() {
        self.jinit_Object_0();
        self.initFields_ResourceRelativeRelationshipFactory();
        self;
    }
    method init_1($level is copy) {
        self.setInitialized_1(True);
    }
    method getResourceRelativeRelationshipList_1($resource is copy) {
        my $listCanBeNull = $!jf_hashtable.get_1($resource);
        if ((!($listCanBeNull).defined)) {
            return $!jf_basicArrayListUtil.getImmutableInstance_0();
        }
        return $listCanBeNull;
    }
    method addResourceRelativeRelationship_2($resource is copy, $hardPoint is copy) {
        my $list = self.getResourceRelativeRelationshipList_1($resource);
        if ((JR.same($list, $!jf_basicArrayListUtil.getImmutableInstance_0()))) {
            $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        }
        $list.add_1($hardPoint);
        $!jf_hashtable.put_2($resource, $list);
    }
    method isLoadingLevel_1($level is copy) {
        return False;
    }
    method isFeature_0() {
        return False;
    }
    method setInitialized_1($initialized is copy) {
        $!jf_initialized = $initialized;
    }
    method isInitialized_0() {
        return $!jf_initialized;
    }
}


JR.register('org::allbinary::game::resource::ResourceRelativeRelationshipFactory', org::allbinary::game::resource::ResourceRelativeRelationshipFactory);

