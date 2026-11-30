# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_ColorDeltaFactory;
my $jsf_ColorDeltaFactory__cacheInterface = Any;

class org::allbinary::media::image::comparison::color::ColorDeltaFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ColorDeltaFactory or org::allbinary::media::image::comparison::color::ColorDeltaFactory.jclinit; }

    method jclinit() {
        return if $jci_ColorDeltaFactory;
        $jci_ColorDeltaFactory = True;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $STATIC_BLOCK = 'Static Block';
        my $instance = 'ColorDeltaFactory';
        {
            $logUtil.putF_3($commonStrings.jf_START, $instance, $STATIC_BLOCK);
            $jsf_ColorDeltaFactory__cacheInterface = JR.c('org::allbinary::logic::util::cache::CacheInterfaceFactory').getInstance_2(JR.c('org::allbinary::logic::util::cache::CacheTypeFactory').getInstance_0().jf_CACHE, JR.c('org::allbinary::logic::util::cache::CachePolicyFactory').getInstance_0().jf_THIRTY_MINUTES_TEN_THOUSAND_MAX);
            $logUtil.putF_3($commonStrings.jf_END, $instance, $STATIC_BLOCK);
            CATCH { default {
                my $jcaughtN68068 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68068, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68068;
            $logUtil.put_4($commonStrings.jf_EXCEPTION, $instance, $STATIC_BLOCK, $e);
                } else {
                    JR.throw($jcaughtN68068);
                }
            } }
        }
    }
    method jsget_cacheInterface() is rw { $jci_ColorDeltaFactory or org::allbinary::media::image::comparison::color::ColorDeltaFactory.jclinit; $jsf_ColorDeltaFactory__cacheInterface }

    method initFields_ColorDeltaFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    
    method jinit_ColorDeltaFactory_0() {
        self.jinit_Object_0();
        self.initFields_ColorDeltaFactory();
        self;
    }
    method getInstance_2($rgb1 is copy, $rgb2 is copy) {
        $jci_ColorDeltaFactory or org::allbinary::media::image::comparison::color::ColorDeltaFactory.jclinit;
        my $colorDelta = $jsf_ColorDeltaFactory__cacheInterface.get_1(JR.c('org::allbinary::media::image::comparison::color::ColorDelta').getKey_2($rgb1, $rgb2));
        if ((!($colorDelta).defined)) {
            $colorDelta = JR.c('org::allbinary::media::image::comparison::color::ColorDelta').new.jinit_ColorDelta_2($rgb1, $rgb2);
        }
        return $colorDelta;
    }
}


JR.register('org::allbinary::media::image::comparison::color::ColorDeltaFactory', org::allbinary::media::image::comparison::color::ColorDeltaFactory);

