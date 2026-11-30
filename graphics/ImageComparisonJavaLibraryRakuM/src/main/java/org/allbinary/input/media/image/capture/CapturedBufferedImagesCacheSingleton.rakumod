# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
use v6.d;
need JR;
need java::lang::Object;
my $jci_CapturedBufferedImagesCacheSingleton;
my $jsf_CapturedBufferedImagesCacheSingleton__cacheInterface = Any;

class org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CapturedBufferedImagesCacheSingleton or org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton.jclinit; }

    method jclinit() {
        return if $jci_CapturedBufferedImagesCacheSingleton;
        $jci_CapturedBufferedImagesCacheSingleton = True;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $STATIC_BLOCK = 'Static Block';
        my $instance = 'CapturedBufferedImagesCacheSingleton';
        {
            $logUtil.putF_3($commonStrings.jf_START, $instance, $STATIC_BLOCK);
            $jsf_CapturedBufferedImagesCacheSingleton__cacheInterface = JR.c('org::allbinary::logic::util::cache::CacheInterfaceFactory').getInstance_2((JR.c('org::allbinary::logic::util::cache::CacheTypeFactory').getInstance_0().jf_SET), (JR.c('org::allbinary::logic::util::cache::CachePolicyFactory').getInstance_0().jf_ONE_MINUTE_FIVE_MAX));
            $logUtil.putF_3($commonStrings.jf_END, $instance, $STATIC_BLOCK);
            CATCH { default {
                my $jcaughtN68045 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68045, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68045;
            $logUtil.put_4($commonStrings.jf_EXCEPTION, $instance, $STATIC_BLOCK, $e);
                } else {
                    JR.throw($jcaughtN68045);
                }
            } }
        }
    }
    method jsget_cacheInterface() is rw { $jci_CapturedBufferedImagesCacheSingleton or org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton.jclinit; $jsf_CapturedBufferedImagesCacheSingleton__cacheInterface }

    method initFields_CapturedBufferedImagesCacheSingleton() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_CapturedBufferedImagesCacheSingleton_0() {
        self.jinit_Object_0();
        self.initFields_CapturedBufferedImagesCacheSingleton();
        self;
    }
    method getInstance_0() {
        $jci_CapturedBufferedImagesCacheSingleton or org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton.jclinit;
        return $jsf_CapturedBufferedImagesCacheSingleton__cacheInterface;
    }
    
}


JR.register('org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton', org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton);

