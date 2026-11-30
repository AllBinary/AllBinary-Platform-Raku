# Generated Code Do Not Modify
# package org.allbinary.media.image.cache
use v6.d;
need JR;
need java::lang::Object;
my $jci_BufferedImagePoolSingleton;
my $jsf_BufferedImagePoolSingleton__poolInterface = Any;

class org::allbinary::media::image::cache::BufferedImagePoolSingleton is java::lang::Object {

    submethod TWEAK() { $jci_BufferedImagePoolSingleton or org::allbinary::media::image::cache::BufferedImagePoolSingleton.jclinit; }

    method jclinit() {
        return if $jci_BufferedImagePoolSingleton;
        $jci_BufferedImagePoolSingleton = True;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $STATIC_BLOCK = 'Static Block';
        my $instance = 'BufferedImagePoolSingleton';
        {
            $logUtil.putF_3($commonStrings.jf_START, $instance, $STATIC_BLOCK);
            $jsf_BufferedImagePoolSingleton__poolInterface = JR.c('org::allbinary::logic::util::cache::PoolInterfaceFactory').getInstance_3(JR.c('org::allbinary::media::image::cache::BufferedImageCacheableFactory').new.jinit_BufferedImageCacheableFactory_0(), JR.c('org::allbinary::logic::util::cache::PoolTypeFactory').getInstance_0().jf_VECTOR_POOL, JR.c('org::allbinary::logic::util::cache::CachePolicyFactory').getInstance_0().jf_MAX_TIME_THOUSAND_MAX);
            $logUtil.putF_3($commonStrings.jf_END, $instance, $STATIC_BLOCK);
            CATCH { default {
                my $jcaughtN67867 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67867, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67867;
            $logUtil.put_4($commonStrings.jf_EXCEPTION, $instance, $STATIC_BLOCK, $e);
                } else {
                    JR.throw($jcaughtN67867);
                }
            } }
        }
    }
    method jsget_poolInterface() is rw { $jci_BufferedImagePoolSingleton or org::allbinary::media::image::cache::BufferedImagePoolSingleton.jclinit; $jsf_BufferedImagePoolSingleton__poolInterface }

    method initFields_BufferedImagePoolSingleton() {
        self;
    }
    
    method jinit_BufferedImagePoolSingleton_0() {
        self.jinit_Object_0();
        self.initFields_BufferedImagePoolSingleton();
        self;
    }
    method getInstance_0() {
        $jci_BufferedImagePoolSingleton or org::allbinary::media::image::cache::BufferedImagePoolSingleton.jclinit;
        return $jsf_BufferedImagePoolSingleton__poolInterface;
    }
}


JR.register('org::allbinary::media::image::cache::BufferedImagePoolSingleton', org::allbinary::media::image::cache::BufferedImagePoolSingleton);

