# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_ConsolidatedMotionRectanglesResultsCacheSingleton;
my $jsf_ConsolidatedMotionRectanglesResultsCacheSingleton__cacheInterface = Any;

class org::allbinary::media::image::comparison::motion::ConsolidatedMotionRectanglesResultsCacheSingleton is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ConsolidatedMotionRectanglesResultsCacheSingleton or org::allbinary::media::image::comparison::motion::ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit; }

    method jclinit() {
        return if $jci_ConsolidatedMotionRectanglesResultsCacheSingleton;
        $jci_ConsolidatedMotionRectanglesResultsCacheSingleton = True;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $STATIC_BLOCK = 'Static Block';
        my $instance = 'MotionRectanglesResultsCacheSingleton';
        {
            $logUtil.putF_3($commonStrings.jf_START, $instance, $STATIC_BLOCK);
            $jsf_ConsolidatedMotionRectanglesResultsCacheSingleton__cacheInterface = JR.c('org::allbinary::logic::util::cache::CacheInterfaceFactory').getInstance_2(JR.c('org::allbinary::logic::util::cache::CacheTypeFactory').getInstance_0().jf_CACHE, JR.c('org::allbinary::logic::util::cache::CachePolicyFactory').getInstance_0().jf_ONE_MINUTE_FIVE_MAX);
            $logUtil.putF_3($commonStrings.jf_END, $instance, $STATIC_BLOCK);
            CATCH { default {
                my $jcaughtN67910 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67910, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67910;
            $logUtil.put_4($commonStrings.jf_EXCEPTION, $instance, $STATIC_BLOCK, $e);
                } else {
                    JR.throw($jcaughtN67910);
                }
            } }
        }
    }
    method jsget_cacheInterface() is rw { $jci_ConsolidatedMotionRectanglesResultsCacheSingleton or org::allbinary::media::image::comparison::motion::ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit; $jsf_ConsolidatedMotionRectanglesResultsCacheSingleton__cacheInterface }

    method initFields_ConsolidatedMotionRectanglesResultsCacheSingleton() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    
    method jinit_ConsolidatedMotionRectanglesResultsCacheSingleton_0() {
        self.jinit_Object_0();
        self.initFields_ConsolidatedMotionRectanglesResultsCacheSingleton();
        self;
    }
    method getInstance_0() {
        $jci_ConsolidatedMotionRectanglesResultsCacheSingleton or org::allbinary::media::image::comparison::motion::ConsolidatedMotionRectanglesResultsCacheSingleton.jclinit;
        return $jsf_ConsolidatedMotionRectanglesResultsCacheSingleton__cacheInterface;
    }
}


JR.register('org::allbinary::media::image::comparison::motion::ConsolidatedMotionRectanglesResultsCacheSingleton', org::allbinary::media::image::comparison::motion::ConsolidatedMotionRectanglesResultsCacheSingleton);

