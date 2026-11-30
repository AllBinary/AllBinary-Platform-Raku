# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
my $jci_PathCacheFactory;
my $jsf_PathCacheFactory__pathFactory = Any;

class org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory is java::lang::Object {
    has $.jf_basicArrayListUtil is rw = Any;
    has $.jf_hashtable is rw = Any;

    submethod TWEAK() { $jci_PathCacheFactory or org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory.jclinit; }

    method jclinit() {
        return if $jci_PathCacheFactory;
        $jci_PathCacheFactory = True;
        $jsf_PathCacheFactory__pathFactory = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory').new.jinit_PathCacheFactory_0();
    }
    method jsget_pathFactory() is rw { $jci_PathCacheFactory or org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory.jclinit; $jsf_PathCacheFactory__pathFactory }

    method initFields_PathCacheFactory() {
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        $!jf_hashtable = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashtable_0();
        self;
    }
    method jinit_PathCacheFactory_0() {
        self.jinit_Object_0();
        self.initFields_PathCacheFactory();
        self;
    }
    method getInstance_0() {
        $jci_PathCacheFactory or org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory.jclinit;
        return $jsf_PathCacheFactory__pathFactory;
    }
    method getSize_0() {
        return $!jf_hashtable.size_0();
    }
    method add_2($pathId is copy, $list is copy) {
        $!jf_hashtable.put_2($pathId, $list);
    }
    method remove_1($pathId is copy) {
        $!jf_hashtable.remove_1($pathId);
    }
    method removeAll_0() {
        $!jf_hashtable.clear_0();
        if (($!jf_hashtable.size_0() > 0)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Did not clear'));
        }
    }
    method getOrCreate_1($pathIdInteger is copy) {
        my $listCanBeNull = $!jf_hashtable.get_1($pathIdInteger);
        if ((!($listCanBeNull).defined)) {
            $listCanBeNull = $!jf_basicArrayListUtil.getImmutableInstance_0();
        }
        return $listCanBeNull;
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory', org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory);

