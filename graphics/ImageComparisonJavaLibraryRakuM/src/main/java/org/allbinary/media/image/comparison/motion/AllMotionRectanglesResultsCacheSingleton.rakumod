# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllMotionRectanglesResultsCacheSingleton;
my $jsf_AllMotionRectanglesResultsCacheSingleton__cacheInterface = Any;

class org::allbinary::media::image::comparison::motion::AllMotionRectanglesResultsCacheSingleton is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AllMotionRectanglesResultsCacheSingleton or org::allbinary::media::image::comparison::motion::AllMotionRectanglesResultsCacheSingleton.jclinit; }

    method jclinit() {
        return if $jci_AllMotionRectanglesResultsCacheSingleton;
        $jci_AllMotionRectanglesResultsCacheSingleton = True;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $STATIC_BLOCK = 'Static Block';
        my $instance = 'MotionRectanglesResultsCacheSingleton';
        {
            $logUtil.putF_3($commonStrings.jf_START, $instance, $STATIC_BLOCK);
            $jsf_AllMotionRectanglesResultsCacheSingleton__cacheInterface = JR.c('org::allbinary::logic::util::cache::CacheInterfaceFactory').getInstance_2(JR.c('org::allbinary::logic::util::cache::CacheTypeFactory').getInstance_0().jf_CACHE, JR.c('org::allbinary::logic::util::cache::CachePolicyFactory').getInstance_0().jf_ONE_MINUTE_FIVE_MAX);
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
    method jsget_cacheInterface() is rw { $jci_AllMotionRectanglesResultsCacheSingleton or org::allbinary::media::image::comparison::motion::AllMotionRectanglesResultsCacheSingleton.jclinit; $jsf_AllMotionRectanglesResultsCacheSingleton__cacheInterface }

    method initFields_AllMotionRectanglesResultsCacheSingleton() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    
    method jinit_AllMotionRectanglesResultsCacheSingleton_0() {
        self.jinit_Object_0();
        self.initFields_AllMotionRectanglesResultsCacheSingleton();
        self;
    }
    method getInstance_0() {
        $jci_AllMotionRectanglesResultsCacheSingleton or org::allbinary::media::image::comparison::motion::AllMotionRectanglesResultsCacheSingleton.jclinit;
        return $jsf_AllMotionRectanglesResultsCacheSingleton__cacheInterface;
    }
}


JR.register('org::allbinary::media::image::comparison::motion::AllMotionRectanglesResultsCacheSingleton', org::allbinary::media::image::comparison::motion::AllMotionRectanglesResultsCacheSingleton);

