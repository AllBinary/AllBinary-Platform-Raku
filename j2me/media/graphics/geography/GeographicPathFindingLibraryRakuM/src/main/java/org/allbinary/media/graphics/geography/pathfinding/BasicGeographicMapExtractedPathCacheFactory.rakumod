# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::cache::BaseBasicArrayListCache;
my $jci_BasicGeographicMapExtractedPathCacheFactory;
my $jsf_BasicGeographicMapExtractedPathCacheFactory__instance = Any;

class org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathCacheFactory is org::allbinary::logic::util::cache::BaseBasicArrayListCache {
    has $.jf_maxConcurrentPaths is rw = 0;
    has $.jf_maxPaths is rw = 0;

    submethod TWEAK() { $jci_BasicGeographicMapExtractedPathCacheFactory or org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathCacheFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicGeographicMapExtractedPathCacheFactory;
        $jci_BasicGeographicMapExtractedPathCacheFactory = True;
        org::allbinary::logic::util::cache::BaseBasicArrayListCache.jclinit;
        $jsf_BasicGeographicMapExtractedPathCacheFactory__instance = JR.c('org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathCacheFactory').new.jinit_BasicGeographicMapExtractedPathCacheFactory_0();
    }
    method jsget_instance() is rw { $jci_BasicGeographicMapExtractedPathCacheFactory or org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathCacheFactory.jclinit; $jsf_BasicGeographicMapExtractedPathCacheFactory__instance }

    method initFields_BasicGeographicMapExtractedPathCacheFactory() {
        self;
    }
    method getInstance_0() {
        $jci_BasicGeographicMapExtractedPathCacheFactory or org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathCacheFactory.jclinit;
        return $jsf_BasicGeographicMapExtractedPathCacheFactory__instance;
    }
    method jinit_BasicGeographicMapExtractedPathCacheFactory_0() {
        self.jinit_BaseBasicArrayListCache_0();
        self.initFields_BasicGeographicMapExtractedPathCacheFactory();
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
    method getPath_0() {
        if ((self.jf_list.size_0() > 0)) {
            return self.jf_list.removeAt_1(0);
        } else {
            return JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1($!jf_maxPaths);
        }
    }
    method release_1($list is copy) {
        $list.clear_0();
        self.jf_list.add_1($list);
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathCacheFactory', org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathCacheFactory);

