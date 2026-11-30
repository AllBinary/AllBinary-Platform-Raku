# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageComparisonResultCacheSingleton;
my $jsf_ImageComparisonResultCacheSingleton__cacheInterface = Any;

class org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ImageComparisonResultCacheSingleton or org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton.jclinit; }

    method jclinit() {
        return if $jci_ImageComparisonResultCacheSingleton;
        $jci_ImageComparisonResultCacheSingleton = True;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $STATIC_BLOCK = 'Static Block';
        my $instance = 'ImageComparisonCacheSingleton';
        {
            $logUtil.putF_3($commonStrings.jf_START, $instance, $STATIC_BLOCK);
            $jsf_ImageComparisonResultCacheSingleton__cacheInterface = JR.c('org::allbinary::logic::util::cache::CacheInterfaceFactory').getInstance_2(JR.c('org::allbinary::logic::util::cache::CacheTypeFactory').getInstance_0().jf_CACHE, JR.c('org::allbinary::logic::util::cache::CachePolicyFactory').getInstance_0().jf_ONE_MINUTE_FIVE_MAX);
            $logUtil.putF_3($commonStrings.jf_END, $instance, $STATIC_BLOCK);
            CATCH { default {
                my $jcaughtN67905 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67905, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67905;
            $logUtil.put_4($commonStrings.jf_EXCEPTION, $instance, $STATIC_BLOCK, $e);
                } else {
                    JR.throw($jcaughtN67905);
                }
            } }
        }
    }
    method jsget_cacheInterface() is rw { $jci_ImageComparisonResultCacheSingleton or org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton.jclinit; $jsf_ImageComparisonResultCacheSingleton__cacheInterface }

    method initFields_ImageComparisonResultCacheSingleton() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    
    method jinit_ImageComparisonResultCacheSingleton_0() {
        self.jinit_Object_0();
        self.initFields_ImageComparisonResultCacheSingleton();
        self;
    }
    method getInstance_0() {
        $jci_ImageComparisonResultCacheSingleton or org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton.jclinit;
        return $jsf_ImageComparisonResultCacheSingleton__cacheInterface;
    }
}


JR.register('org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton', org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton);

