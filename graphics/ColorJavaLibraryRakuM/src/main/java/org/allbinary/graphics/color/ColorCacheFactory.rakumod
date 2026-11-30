# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_ColorCacheFactory;
my $jsf_ColorCacheFactory__cacheInterface = Any;

class org::allbinary::graphics::color::ColorCacheFactory is java::lang::Object {

    submethod TWEAK() { $jci_ColorCacheFactory or org::allbinary::graphics::color::ColorCacheFactory.jclinit; }

    method jclinit() {
        return if $jci_ColorCacheFactory;
        $jci_ColorCacheFactory = True;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $STATIC_BLOCK = 'Static Block';
        {
            $logUtil.putF_3($commonStrings.jf_START, JR.classOf('org::allbinary::graphics::color::ColorCacheFactory'), $STATIC_BLOCK);
            $jsf_ColorCacheFactory__cacheInterface = JR.c('org::allbinary::logic::util::cache::AutomaticCacheInterfaceFactory').getInstance_3(JR.c('org::allbinary::graphics::color::ColorCacheableFactory').new.jinit_ColorCacheableFactory_0(), JR.c('org::allbinary::logic::util::cache::CacheTypeFactory').getInstance_0().jf_CACHE, JR.c('org::allbinary::logic::util::cache::CachePolicyFactory').getInstance_0().jf_THIRTY_MINUTES_TEN_THOUSAND_MAX);
            $logUtil.putF_3($commonStrings.jf_END, JR.classOf('org::allbinary::graphics::color::ColorCacheFactory'), $STATIC_BLOCK);
            CATCH { default {
                my $jcaughtN67866 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67866, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67866;
            $logUtil.put_4($commonStrings.jf_EXCEPTION, JR.classOf('org::allbinary::graphics::color::ColorCacheFactory'), $STATIC_BLOCK, $e);
                } else {
                    JR.throw($jcaughtN67866);
                }
            } }
        }
    }
    method jsget_cacheInterface() is rw { $jci_ColorCacheFactory or org::allbinary::graphics::color::ColorCacheFactory.jclinit; $jsf_ColorCacheFactory__cacheInterface }

    method initFields_ColorCacheFactory() {
        self;
    }
    
    method jinit_ColorCacheFactory_0() {
        self.jinit_Object_0();
        self.initFields_ColorCacheFactory();
        self;
    }
    method getInstance_0() {
        $jci_ColorCacheFactory or org::allbinary::graphics::color::ColorCacheFactory.jclinit;
        return $jsf_ColorCacheFactory__cacheInterface;
    }
}


JR.register('org::allbinary::graphics::color::ColorCacheFactory', org::allbinary::graphics::color::ColorCacheFactory);

