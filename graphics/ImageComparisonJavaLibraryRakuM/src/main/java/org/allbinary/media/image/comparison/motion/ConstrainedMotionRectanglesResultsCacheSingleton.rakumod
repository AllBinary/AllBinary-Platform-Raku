# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
use v6.d;
need JR;
need java::lang::Object;
my $jci_ConstrainedMotionRectanglesResultsCacheSingleton;
my $jsf_ConstrainedMotionRectanglesResultsCacheSingleton__cacheInterface = Any;

class org::allbinary::media::image::comparison::motion::ConstrainedMotionRectanglesResultsCacheSingleton is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ConstrainedMotionRectanglesResultsCacheSingleton or org::allbinary::media::image::comparison::motion::ConstrainedMotionRectanglesResultsCacheSingleton.jclinit; }

    method jclinit() {
        return if $jci_ConstrainedMotionRectanglesResultsCacheSingleton;
        $jci_ConstrainedMotionRectanglesResultsCacheSingleton = True;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $STATIC_BLOCK = 'Static Block';
        my $instance = 'MotionRectanglesResultsCacheSingleton';
        {
            $logUtil.putF_3($commonStrings.jf_START, $instance, $STATIC_BLOCK);
            $jsf_ConstrainedMotionRectanglesResultsCacheSingleton__cacheInterface = JR.c('org::allbinary::logic::util::cache::CacheInterfaceFactory').getInstance_2(JR.c('org::allbinary::logic::util::cache::CacheTypeFactory').getInstance_0().jf_CACHE, JR.c('org::allbinary::logic::util::cache::CachePolicyFactory').getInstance_0().jf_ONE_MINUTE_FIVE_MAX);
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
    method jsget_cacheInterface() is rw { $jci_ConstrainedMotionRectanglesResultsCacheSingleton or org::allbinary::media::image::comparison::motion::ConstrainedMotionRectanglesResultsCacheSingleton.jclinit; $jsf_ConstrainedMotionRectanglesResultsCacheSingleton__cacheInterface }

    method initFields_ConstrainedMotionRectanglesResultsCacheSingleton() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    
    method jinit_ConstrainedMotionRectanglesResultsCacheSingleton_0() {
        self.jinit_Object_0();
        self.initFields_ConstrainedMotionRectanglesResultsCacheSingleton();
        self;
    }
    method getInstance_0() {
        $jci_ConstrainedMotionRectanglesResultsCacheSingleton or org::allbinary::media::image::comparison::motion::ConstrainedMotionRectanglesResultsCacheSingleton.jclinit;
        return $jsf_ConstrainedMotionRectanglesResultsCacheSingleton__cacheInterface;
    }
}


JR.register('org::allbinary::media::image::comparison::motion::ConstrainedMotionRectanglesResultsCacheSingleton', org::allbinary::media::image::comparison::motion::ConstrainedMotionRectanglesResultsCacheSingleton);

