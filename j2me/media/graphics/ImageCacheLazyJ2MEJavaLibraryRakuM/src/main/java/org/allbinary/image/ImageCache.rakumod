# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::image::ImageCacheBase;
need org::allbinary::canvas::Processor;
need org::allbinary::canvas::Processor;
need org::allbinary::canvas::Processor;
need org::allbinary::canvas::Processor;
my $jci_ImageCache;
my $jsf_ImageCache__NULL_IMAGE_CACHE = Any;
my $jci_ImageCache_NotHTMLProcessor;
my $jci_ImageCache_NotHTMLEndProcessor;
my $jci_ImageCache_HTMLEndProcessor;
my $jci_ImageCache_FirstProcessor;

class org::allbinary::image::ImageCache is org::allbinary::image::ImageCacheBase {
    has $.jf_tsUtil is rw = Any;
    has $.jf_concurrentImageLoadingProcessor is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_resourceUtil is rw = Any;
    has $.jf_gameGlobalsFactory is rw = Any;
    has $.jf_gdResources is rw = Any;
    has $.jf_loadNowList is rw = Any;
    has $.jf_loadSoonList is rw = Any;
    has $.jf_loadList is rw = Any;
    has $.jf_loadAfterList is rw = Any;
    has $.jf_lock is rw = Any;
    has $.jf_firstTime is rw = False;
    has $.jf_totalLoaded is rw = 0;
    has $.jf_progressEnded is rw = False;
    has $.jf_hasAnyLazyAnimationFactories is rw = False;
    has $.jf_processor is rw = Any;
    has $.jf_endProcessor is rw = Any;
    has $.jf_LOAD_IMAGE_FOR_ANIMATION is rw = Any;

    submethod TWEAK() { $jci_ImageCache or org::allbinary::image::ImageCache.jclinit; }

    method jclinit() {
        return if $jci_ImageCache;
        $jci_ImageCache = True;
        org::allbinary::image::ImageCacheBase.jclinit;
        $jsf_ImageCache__NULL_IMAGE_CACHE = JR.c('org::allbinary::image::ImageCache').new.jinit_ImageCache_0();
    }
    method jsget_NULL_IMAGE_CACHE() is rw { $jci_ImageCache or org::allbinary::image::ImageCache.jclinit; $jsf_ImageCache__NULL_IMAGE_CACHE }

    method initFields_ImageCache() {
        $!jf_tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        $!jf_concurrentImageLoadingProcessor = JR.c('org::allbinary::thread::ConcurrentImageLoadingProcessor').new.jinit_ConcurrentImageLoadingProcessor_1(self);
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $!jf_resourceUtil = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0();
        $!jf_gameGlobalsFactory = JR.c('org::allbinary::canvas::GameGlobalsFactory').getInstance_0();
        $!jf_gdResources = JR.c('org::allbinary::game::gd::resource::GDResources').getInstance_0();
        $!jf_loadNowList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_loadSoonList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_loadList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_loadAfterList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_lock = JR.c('org::allbinary::thread::SynchObject').new.jinit_SynchObject_0();
        $!jf_firstTime = True;
        $!jf_totalLoaded = 0;
        $!jf_progressEnded = False;
        $!jf_hasAnyLazyAnimationFactories = False;
        $!jf_processor = JR.c('org::allbinary::image::ImageCache_FirstProcessor').new.jinit_ImageCache_FirstProcessor_0();
        $!jf_endProcessor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
        $!jf_LOAD_IMAGE_FOR_ANIMATION = 'Load Image Animation';
        self;
    }
    method jinit_ImageCache_0() {
        self.jinit_ImageCacheBase_0();
        self.initFields_ImageCache();
        self;
    }
    method firstProcess_0() {
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $isHTML = JR.c('org::allbinary::J2MEUtil').isHTML_0();
        if ($isHTML) {
            $!jf_processor = JR.c('org::allbinary::canvas::Processor').getInstance_0();
            $!jf_endProcessor = JR.c('org::allbinary::image::ImageCache_HTMLEndProcessor').new.jinit_ImageCache_HTMLEndProcessor_0();
        } else {
            $!jf_processor = JR.c('org::allbinary::image::ImageCache_NotHTMLProcessor').new.jinit_ImageCache_NotHTMLProcessor_0();
            $!jf_endProcessor = JR.c('org::allbinary::image::ImageCache_NotHTMLEndProcessor').new.jinit_ImageCache_NotHTMLEndProcessor_0();
            {
                self.runTask_0();
                CATCH { default {
                    my $jcaughtN93983 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN93983, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN93983;
                $logUtil.putF_3($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_END_METHOD_NAME);
                    } else {
                        JR.throw($jcaughtN93983);
                    }
                } }
            }
        }
    }
    method addListener_1($renderer is copy) {
    }
    method waitForLoadNow_0() {
        if ($!jf_firstTime) {
            my $abToGBUtil = JR.c('org::allbinary::game::canvas::ABToGBUtil').getInstance_0();
            my $abCanvas = $abToGBUtil.jf_abCanvas;
            while ((($!jf_loadNowList.isEmpty_0() && (((!$abCanvas.isInitialized_0()) || (($abCanvas.isInitialized_0() && $!jf_hasAnyLazyAnimationFactories))))) && (!$!jf_progressEnded))) {
                JR.c('java::lang::Thread').sleep_1(120);
            }
            $!jf_firstTime = False;
        }
    }
    method loadImageForAnimation_0() {
        my $lazyImageRotationAnimation = Any;
        {;
            if ($!jf_loadNowList.isEmpty_0()) {
                $!jf_endProcessor.process_0();
                if ($!jf_loadSoonList.isEmpty_0()) {
                    if ($!jf_loadAfterList.isEmpty_0()) {
                        if ($!jf_firstTime) {
                        } elsif ($!jf_gameGlobalsFactory.jf_newCanvas) {
                        } else {
                            self.loadNextImage_0();
                        }
                        return;
                    } else {
                        $lazyImageRotationAnimation = $!jf_loadAfterList.get_1(0);
                        if (self.loadImageForLazyAnimation_1($lazyImageRotationAnimation)) {
                            $!jf_loadAfterList.remove_1($lazyImageRotationAnimation);
                        }
                    }
                } else {
                    $lazyImageRotationAnimation = $!jf_loadSoonList.get_1(0);
                    if (self.loadImageForLazyAnimation_1($lazyImageRotationAnimation)) {
                        $!jf_loadSoonList.remove_1($lazyImageRotationAnimation);
                    }
                }
                return;
            }
            $lazyImageRotationAnimation = $!jf_loadNowList.get_1(0);
        }
        if (self.loadImageForLazyAnimation_1($lazyImageRotationAnimation)) {
            {;
                $!jf_loadNowList.remove_1($lazyImageRotationAnimation);
            }
            if (($lazyImageRotationAnimation.jf_layoutIndex != 0)) {
                my $list = self.getAssociated_1($lazyImageRotationAnimation);
                {;
                    my $size = $list.size_0();
                    if (($size > 0)) {
                        $!jf_loadSoonList.addAllList_1($list);
                    }
                }
            }
            my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
            my $isHTML = JR.c('org::allbinary::J2MEUtil').isHTML_0();
            if (($!jf_loadNowList.isEmpty_0() && (((!$isHTML) || $!jf_firstTime)))) {
                $progressCanvas.endFromInitialLazyLoadingComplete_0();
            } else {
                if ((JR.irem($!jf_totalLoaded, 10) == 0)) {
                    $progressCanvas.addNormalPortion_2(1, $!jf_LOAD_IMAGE_FOR_ANIMATION);
                }
            }
        }
    }
    method loadImages_0() {
        while (((!$!jf_loadList.isEmpty_0()) || (!$!jf_loadNowList.isEmpty_0()))) {
            self.loadImageForAnimations_0();
            self.loadNextImage_0();
        }
    }
    method loadImageForAnimations_0() {
        while ((!$!jf_loadNowList.isEmpty_0())) {
            self.loadImageForAnimation_0();
        }
    }
    method loadRemainingAnimations_0() {
        while (((!$!jf_loadAfterList.isEmpty_0()) || (!$!jf_loadNowList.isEmpty_0()))) {
            while ((!$!jf_loadNowList.isEmpty_0())) {
                self.loadImageForAnimation_0();
            }
            my $lazyImageRotationAnimation = Any;
            {;
                if ((!$!jf_loadAfterList.isEmpty_0())) {
                    $lazyImageRotationAnimation = $!jf_loadAfterList.removeAt_1(0);
                }
            }
            if ((($lazyImageRotationAnimation).defined)) {
                self.loadImageForLazyAnimation_1($lazyImageRotationAnimation);
            }
        }
    }
    method loadImageForLazyAnimation_1($lazyImageRotationAnimation is copy) {
        my $image = $lazyImageRotationAnimation.jf_animationInterfaceFactoryInterface.getImage_0();
        if (self.loadImage_1($image)) {
            $lazyImageRotationAnimation.setRealAnimation_0();
            return True;
        }
        return False;
    }
    method loadNextImage_0() {
        my $image = Any;
        {;
            if (($!jf_loadList.size_0() == 0)) {
                return;
            }
            $image = $!jf_loadList.removeAt_1(0);
        }
        self.loadImage_1($image);
    }
    method loadImage_1($image is copy) {
        if ($image.isReady_0()) {
            return True;
        } else {
            if ((($image.getImage_0()).defined)) {
                if ($image.setReady_0()) {
                    if ($image.isReady_0()) {
                        JR.inc('INT', $!jf_totalLoaded, 1);
                        return True;
                    }
                }
            } else {
                my $key = $image.getName_0();
                my $image2 = self.creatImage_1($key);
                if ($image2.isReady_0()) {
                    self.init_2($image, $image2);
                    return True;
                } else {
                    $image.setImage_1($image2.getImage_0());
                }
            }
        }
        return False;
    }
    method init_2($image is copy, $image2 is copy) {
        $image.init_1($image2.getImage_0());
    }
    method creatImage_1($key is copy) {
        my $inputStream = $!jf_resourceUtil.getResourceAsStream_1($key);
        my $image = JR.c('org::allbinary::image::ImageFactory').getInstance_0().createImageFromInputStream_1($inputStream);
        $image.setName_1($key);
        return $image;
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
            if ((self.jf_nextIndex > JR.i32(self.jf_widths.elems - 1))) {
                if (($foundIndex == JR.i32(-1))) {
                    $foundIndex = self.jf_nextIndex;
                    self.jf_widths[self.jf_nextIndex] = $width;
                    self.jf_heights[self.jf_nextIndex] = $height;
                    self.jf_nextIndex++;
                }
                self.jf_listOfList[$foundIndex].add_1($image);
            }
        }
        return $image;
    }
    method getWithKey_1($key is copy) {
        my $image = self.getImage_1($key);
        if ((JR.same($image, JR.c('javax::microedition::lcdui::NullImage').jsget_NULL_IMAGE))) {
            my $inputStream = Any;
            {
                $image = self.createImageFromInputStream_2($key, $inputStream);
                CATCH { default {
                    my $jcaughtN98566 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN98566, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN98566;
                self.jf_logUtil.put_4('Exception: Trying Again After GC', self, $!jf_commonStrings.jf_GET, $e);
                self.jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('InputStream: ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($inputStream)).toString_0(), self, $!jf_commonStrings.jf_GET);
                $!jf_tsUtil.gc_0();
                $!jf_tsUtil.gc_0();
                self.jf_logUtil.putF_3(JR.c('org::allbinary::system::Memory').getInfo_0(), self, $!jf_commonStrings.jf_GET);
                JR.c('java::lang::Thread').sleep_1(100);
                $image = self.createImageFromInputStream_2($key, $inputStream);
                    } else {
                        JR.throw($jcaughtN98566);
                    }
                } }
            }
            self.jf_hashtable.put_2($key, $image);
        }
        return $image;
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
    method createImageFromInputStream_2($key is copy, $inputStream is copy) {
        my $gdLazyResources = JR.c('org::allbinary::game::gd::resource::GDLazyResources').getInstance_0();
        my $resourceStringArray = $gdLazyResources.jf_requiredResourcesBeforeLoadingArray;
        my $size = $resourceStringArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            if ((JR.same($key, $resourceStringArray[$index]))) {
                return self.creatImage_1($key);
            }
        }
        }
        self.runTask_0();
        my $index = self.getIndex_1($key);
        my $width = $gdLazyResources.jf_imageResourceWidthArray[$index];
        my $height = $gdLazyResources.jf_imageResourceHeightArray[$index];
        my $image = self.createImageLater_3($key, $width, $height);
        {;
            $!jf_loadList.add_1($image);
        }
        return $image;
    }
    method createImageLater_3($key is copy, $width is copy, $height is copy) {
        return JR.c('javax::microedition::lcdui::Image').createImageLater_3($key, $width, $height);
    }
    method getAssociated_1($lazyImageRotationAnimation is copy) {
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        {;
            my $lazyImageRotationAnimation2 = Any;
            my $size = $!jf_loadAfterList.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $lazyImageRotationAnimation2 = $!jf_loadAfterList.get_1($index);
                if (($lazyImageRotationAnimation2.jf_instanceId == $lazyImageRotationAnimation.jf_instanceId)) {
                    $list.add_1($lazyImageRotationAnimation2);
                }
            }
            }
            my $size2 = $list.size_0();
            {
                my $index = 0;
                loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
                $!jf_loadAfterList.remove_1($list.get_1($index));
            }
            }
        }
        return $list;
    }
    method add_1($lazyImageRotationAnimation is copy) {
        {;
            $!jf_loadAfterList.add_1($lazyImageRotationAnimation);
        }
    }
    method insertFirst_1($lazyImageRotationAnimation is copy) {
        if ($!jf_loadNowList.contains_1($lazyImageRotationAnimation)) {
        } else {
            {;
                $!jf_loadNowList.add_1($lazyImageRotationAnimation);
                $!jf_loadAfterList.remove_1($lazyImageRotationAnimation);
            }
        }
        self.runTask_0();
    }
    method progressEnded_0() {
        $!jf_progressEnded = True;
    }
    method runTask_0() {
        $!jf_processor.process_0();
    }
    method initProgress_0() {
        if ($!jf_firstTime) {
            $!jf_firstTime = False;
        }
    }
    method isLazy_0() {
        return True;
    }
}

class org::allbinary::image::ImageCache_NotHTMLProcessor is org::allbinary::canvas::Processor {

    submethod TWEAK() { $jci_ImageCache_NotHTMLProcessor or org::allbinary::image::ImageCache_NotHTMLProcessor.jclinit; }

    method jclinit() {
        return if $jci_ImageCache_NotHTMLProcessor;
        $jci_ImageCache_NotHTMLProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_ImageCache_NotHTMLProcessor() {
        self;
    }

    method jinit_ImageCache_NotHTMLProcessor_0() {
        self.jinit_Processor_0();
        self.initFields_ImageCache_NotHTMLProcessor();
        self;
    }
        method process_0() {
            self.jf_concurrentImageLoadingProcessor.runTask_0();
        }
}

class org::allbinary::image::ImageCache_NotHTMLEndProcessor is org::allbinary::canvas::Processor {

    submethod TWEAK() { $jci_ImageCache_NotHTMLEndProcessor or org::allbinary::image::ImageCache_NotHTMLEndProcessor.jclinit; }

    method jclinit() {
        return if $jci_ImageCache_NotHTMLEndProcessor;
        $jci_ImageCache_NotHTMLEndProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_ImageCache_NotHTMLEndProcessor() {
        self;
    }

    method jinit_ImageCache_NotHTMLEndProcessor_0() {
        self.jinit_Processor_0();
        self.initFields_ImageCache_NotHTMLEndProcessor();
        self;
    }
        method process_0() {
            my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
            $progressCanvas.endIfPaintedSinceStart_0();
        }
}

class org::allbinary::image::ImageCache_HTMLEndProcessor is org::allbinary::canvas::Processor {

    submethod TWEAK() { $jci_ImageCache_HTMLEndProcessor or org::allbinary::image::ImageCache_HTMLEndProcessor.jclinit; }

    method jclinit() {
        return if $jci_ImageCache_HTMLEndProcessor;
        $jci_ImageCache_HTMLEndProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_ImageCache_HTMLEndProcessor() {
        self;
    }

    method jinit_ImageCache_HTMLEndProcessor_0() {
        self.jinit_Processor_0();
        self.initFields_ImageCache_HTMLEndProcessor();
        self;
    }
        method process_0() {
            my $size = self.jf_gdResources.jf_currentLayoutRequiredTotal;
            if (($size == 0)) {
                my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
                $progressCanvas.endIfPaintedSinceStart_0();
            } elsif ((self.jf_totalLoaded > JR.idiv($size, 12))) {
                my $progressCanvas = JR.c('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory').getInstance_0();
                $progressCanvas.endIfPaintedSinceStart_0();
                self.jf_endProcessor = JR.c('org::allbinary::image::ImageCache_NotHTMLEndProcessor').new.jinit_ImageCache_NotHTMLEndProcessor_0();
            }
        }
}

class org::allbinary::image::ImageCache_FirstProcessor is org::allbinary::canvas::Processor {

    submethod TWEAK() { $jci_ImageCache_FirstProcessor or org::allbinary::image::ImageCache_FirstProcessor.jclinit; }

    method jclinit() {
        return if $jci_ImageCache_FirstProcessor;
        $jci_ImageCache_FirstProcessor = True;
        org::allbinary::canvas::Processor.jclinit;
    }

    method initFields_ImageCache_FirstProcessor() {
        self;
    }

    method jinit_ImageCache_FirstProcessor_0() {
        self.jinit_Processor_0();
        self.initFields_ImageCache_FirstProcessor();
        self;
    }
        method process_0() {
            self.jouter.firstProcess_0();
        }
}


JR.register('org::allbinary::image::ImageCache', org::allbinary::image::ImageCache);
JR.register('org::allbinary::image::ImageCache_NotHTMLProcessor', org::allbinary::image::ImageCache_NotHTMLProcessor);
JR.register('org::allbinary::image::ImageCache_NotHTMLEndProcessor', org::allbinary::image::ImageCache_NotHTMLEndProcessor);
JR.register('org::allbinary::image::ImageCache_HTMLEndProcessor', org::allbinary::image::ImageCache_HTMLEndProcessor);
JR.register('org::allbinary::image::ImageCache_FirstProcessor', org::allbinary::image::ImageCache_FirstProcessor);

