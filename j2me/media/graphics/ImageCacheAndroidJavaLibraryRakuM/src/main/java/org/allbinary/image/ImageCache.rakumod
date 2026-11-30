# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::ImageCacheBase;
my $jci_ImageCache;
my $jsf_ImageCache__NULL_IMAGE_CACHE = Any;

class org::allbinary::image::ImageCache is org::allbinary::image::ImageCacheBase {
    has $.jf_commonStrings is rw = Any;
    has $.jf_systemWrapper is rw = Any;
    has $.jf_tsUtil is rw = Any;

    submethod TWEAK() { $jci_ImageCache or org::allbinary::image::ImageCache.jclinit; }

    method jclinit() {
        return if $jci_ImageCache;
        $jci_ImageCache = True;
        org::allbinary::image::ImageCacheBase.jclinit;
        $jsf_ImageCache__NULL_IMAGE_CACHE = JR.c('org::allbinary::image::ImageCache').new.jinit_ImageCache_0();
    }
    method jsget_NULL_IMAGE_CACHE() is rw { $jci_ImageCache or org::allbinary::image::ImageCache.jclinit; $jsf_ImageCache__NULL_IMAGE_CACHE }

    method initFields_ImageCache() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_systemWrapper = JR.c('org::allbinary::logic::ABSystemWrapper').getInstance_0();
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        self;
    }
    method jinit_ImageCache_0() {
        self.jinit_ImageCacheBase_0();
        self.initFields_ImageCache();
        self;
    }
    method addListener_1($renderer is copy) {
    }
    method getIndex_1($key is copy) {
        my $gdResources = JR.c('org::allbinary::game::gd::resource::GDResources').getInstance_0();
        my $resourceStringArray = $gdResources.jf_resourceStringArray;
        my $size = $resourceStringArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if ((JR.same($resourceStringArray[$index], $key))) {
                return $index;
            }
        }
        }
        self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('unable to find key: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($key)).toString_0(), self, $!jf_commonStrings.jf_RUN);
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method get_3($caller is copy, $width is copy, $height is copy) {
        my $foundIndex = self.getIndexWH_2($width, $height);
        my $image = self.getFromAvailable_3($foundIndex, $width, $height);
        if ((JR.same($image, JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
            self.jf_volume = JR.arith('PLUS', self.jf_volume, JR.i32($width * $height));
            if ((self.jf_volume > 32000)) {
                $!jf_tsUtil.gc_0();
                self.jf_volume = 0;
            }
            $image = self.createImage_3($caller, $width, $height);
            if (($foundIndex == JR.i32(-1))) {
                $foundIndex = self.jf_nextIndex;
                self.jf_widths[self.jf_nextIndex] = $width;
                self.jf_heights[self.jf_nextIndex] = $height;
                self.jf_nextIndex++;
            }
            self.jf_listOfList[$foundIndex].add_1($image);
        }
        return $image;
    }
    method getWithKey_1($key is copy) {
        my $resourceUtil = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0();
        my $resourceId = $resourceUtil.getResourceId_1($key);
        my $image = self.getImage_1($resourceId);
        if ((JR.same($image, JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
            my $inputStream = $resourceUtil.getResourceAsStream_1($key);
            {
                self.jf_logUtil.putF_3(JR.c('org::allbinary::system::Memory').getInfo_0(), self, $!jf_commonStrings.jf_GET);
                $image = self.createImageFromInputStream_2($key, $inputStream);
                CATCH { default {
                    my $jcaughtN76622 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN76622, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN76622;
                self.jf_logUtil.put_4('Exception: Trying Again After GC', self, $!jf_commonStrings.jf_GET, $e);
                self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('InputStream: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($inputStream)).toString_0(), self, $!jf_commonStrings.jf_GET);
                $!jf_tsUtil.gc_0();
                $!jf_tsUtil.gc_0();
                self.jf_logUtil.putF_3(JR.c('org::allbinary::system::Memory').getInfo_0(), self, $!jf_commonStrings.jf_GET);
                JR.c('java::lang::Thread').sleep_1(100);
                $image = self.createImageFromInputStream_2($key, $inputStream);
                    } else {
                        JR.throw($jcaughtN76622);
                    }
                } }
            }
            $inputStream.close_0();
            self.jf_hashtable.put_2($resourceId, $image);
        }
        return $image;
    }
    method runTask_0() {
    }
    method isLazy_0() {
        return False;
    }
}


JR.register('org::allbinary::image::ImageCache', org::allbinary::image::ImageCache);

