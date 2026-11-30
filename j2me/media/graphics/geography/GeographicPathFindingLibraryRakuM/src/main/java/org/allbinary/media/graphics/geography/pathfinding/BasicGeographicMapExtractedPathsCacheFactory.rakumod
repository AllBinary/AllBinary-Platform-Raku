# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::BaseBasicArrayListCache;
my $jci_BasicGeographicMapExtractedPathsCacheFactory;
my $jsf_BasicGeographicMapExtractedPathsCacheFactory__instance = Any;

class org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory is org::allbinary::logic::util::cache::BaseBasicArrayListCache {
    has $.jf_maxConcurrentPaths is rw = 0;
    has $.jf_maxPaths is rw = 0;

    submethod TWEAK() { $jci_BasicGeographicMapExtractedPathsCacheFactory or org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicGeographicMapExtractedPathsCacheFactory;
        $jci_BasicGeographicMapExtractedPathsCacheFactory = True;
        org::allbinary::logic::util::cache::BaseBasicArrayListCache.jclinit;
        $jsf_BasicGeographicMapExtractedPathsCacheFactory__instance = JR.c('org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory').new.jinit_BasicGeographicMapExtractedPathsCacheFactory_0();
    }
    method jsget_instance() is rw { $jci_BasicGeographicMapExtractedPathsCacheFactory or org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory.jclinit; $jsf_BasicGeographicMapExtractedPathsCacheFactory__instance }

    method initFields_BasicGeographicMapExtractedPathsCacheFactory() {
        self;
    }
    method getInstance_0() {
        $jci_BasicGeographicMapExtractedPathsCacheFactory or org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory.jclinit;
        return $jsf_BasicGeographicMapExtractedPathsCacheFactory__instance;
    }
    method jinit_BasicGeographicMapExtractedPathsCacheFactory_0() {
        self.jinit_BaseBasicArrayListCache_0();
        self.initFields_BasicGeographicMapExtractedPathsCacheFactory();
        self;
    }
    method init_2($maxConcurrentPaths is copy, $maxPaths is copy) {
        if (($maxConcurrentPaths != $!jf_maxConcurrentPaths)) {
            {
                my $index = $maxConcurrentPaths;
                loop (; ($index >= $!jf_maxConcurrentPaths); JR.inc('INT', $index, -1)) {
                self.jf_list.add_1(JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1($maxPaths));
            }
            }
            $!jf_maxConcurrentPaths = $maxConcurrentPaths;
        }
        $!jf_maxPaths = $maxPaths;
    }
    method getPaths_0() {
        if ((self.jf_list.size_0() > 0)) {
            return self.jf_list.removeAt_1(0);
        } else {
            return JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1($!jf_maxPaths);
        }
    }
    method release_1($list is copy) {
        {
            my $index = JR.i32($list.size_0() - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            JR.c('org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathCacheFactory').getInstance_0().release_1($list.get_1($index));
        }
        }
        $list.clear_0();
        self.jf_list.add_1($list);
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory', org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory);

