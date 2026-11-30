# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.pixel
use v6.d;
need JR;
need java::lang::Object;
my $jci_PixelDeltaFactory;
my $jsf_PixelDeltaFactory__cacheInterface = Any;

class org::allbinary::media::image::comparison::pixel::PixelDeltaFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PixelDeltaFactory or org::allbinary::media::image::comparison::pixel::PixelDeltaFactory.jclinit; }

    method jclinit() {
        return if $jci_PixelDeltaFactory;
        $jci_PixelDeltaFactory = True;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $STATIC_BLOCK = 'Static Block';
        my $instance = 'PixelDeltaFactory';
        {
            $logUtil.putF_3($commonStrings.jf_START, $instance, $STATIC_BLOCK);
            $jsf_PixelDeltaFactory__cacheInterface = JR.c('org::allbinary::logic::util::cache::CacheInterfaceFactory').getInstance_2(JR.c('org::allbinary::logic::util::cache::CacheTypeFactory').getInstance_0().jf_CACHE, JR.c('org::allbinary::logic::util::cache::CachePolicyFactory').getInstance_0().jf_THIRTY_MINUTES_TEN_THOUSAND_MAX);
            $logUtil.putF_3($commonStrings.jf_END, $instance, $STATIC_BLOCK);
            CATCH { default {
                my $jcaughtN68483 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68483, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68483;
            $logUtil.put_4($commonStrings.jf_EXCEPTION, $instance, $STATIC_BLOCK, $e);
                } else {
                    JR.throw($jcaughtN68483);
                }
            } }
        }
    }
    method jsget_cacheInterface() is rw { $jci_PixelDeltaFactory or org::allbinary::media::image::comparison::pixel::PixelDeltaFactory.jclinit; $jsf_PixelDeltaFactory__cacheInterface }

    method initFields_PixelDeltaFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    
    method jinit_PixelDeltaFactory_0() {
        self.jinit_Object_0();
        self.initFields_PixelDeltaFactory();
        self;
    }
    method getInstance_4($x is copy, $y is copy, $rgb1 is copy, $rgb2 is copy) {
        $jci_PixelDeltaFactory or org::allbinary::media::image::comparison::pixel::PixelDeltaFactory.jclinit;
        my $point = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().createXY_2($x, $y);
        my $colorDelta = JR.c('org::allbinary::media::image::comparison::color::ColorDeltaFactory').getInstance_2($rgb1, $rgb2);
        my $pixelDelta = $jsf_PixelDeltaFactory__cacheInterface.get_1(JR.c('org::allbinary::media::image::comparison::pixel::PixelDelta').getKey_2($point, $colorDelta));
        if ((!($pixelDelta).defined)) {
            $pixelDelta = JR.c('org::allbinary::media::image::comparison::pixel::PixelDelta').new.jinit_PixelDelta_2($point, $colorDelta);
        }
        return $pixelDelta;
    }
}


JR.register('org::allbinary::media::image::comparison::pixel::PixelDeltaFactory', org::allbinary::media::image::comparison::pixel::PixelDeltaFactory);

