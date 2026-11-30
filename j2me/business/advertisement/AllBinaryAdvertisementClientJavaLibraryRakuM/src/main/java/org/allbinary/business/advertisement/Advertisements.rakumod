# Generated Code Do Not Modify
# package org.allbinary.business.advertisement
use v6.d;
need JR;
need java::lang::Object;
my $jci_Advertisements;

class org::allbinary::business::advertisement::Advertisements is java::lang::Object {
    has $.jf_bannerList is rw = Any;
    has $.jf_pageList is rw = Any;
    has $.jf_myRandomFactory is rw = Any;

    submethod TWEAK() { $jci_Advertisements or org::allbinary::business::advertisement::Advertisements.jclinit; }

    method jclinit() {
        return if $jci_Advertisements;
        $jci_Advertisements = True;
    }

    method initFields_Advertisements() {
        $!jf_bannerList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_pageList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_myRandomFactory = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0();
        self;
    }

    method jinit_Advertisements_0() {
        self.jinit_Object_0();
        self.initFields_Advertisements();
        self;
    }
    method addPage_1($advertisementProcessorInterface is copy) {
        if ((!$!jf_pageList.contains_1($advertisementProcessorInterface))) {
            $!jf_pageList.add_1($advertisementProcessorInterface);
        }
    }
    method startRandomPage_0() {
        my $size = $!jf_pageList.size_0();
        if (($size > 0)) {
            my $random = $!jf_myRandomFactory.getAbsoluteNextInt_1($size);
            my $advertisementProcessorInterface = $!jf_pageList.jf_objectArray[$random];
            $advertisementProcessorInterface.start_0();
        }
    }
    method processRandomPage_0() {
        if (JR.c('org::allbinary::logic::system::security::licensing::LockedUtil').getInstance_0().isLocked_0()) {
            my $size = $!jf_pageList.size_0();
            if (($size > 0)) {
                my $random = $!jf_myRandomFactory.getAbsoluteNextInt_1($size);
                my $advertisementProcessorInterface = $!jf_pageList.jf_objectArray[$random];
                $advertisementProcessorInterface.process_0();
            }
        }
    }
    method stopAllPage_0() {
        {
            my $index = $!jf_pageList.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            my $advertisementProcessorInterface = $!jf_pageList.jf_objectArray[$index];
            $advertisementProcessorInterface.stop_0();
        }
        }
    }
    method addBanner_1($advertisementProcessorInterface is copy) {
        if ((!$!jf_bannerList.contains_1($advertisementProcessorInterface))) {
            $!jf_bannerList.add_1($advertisementProcessorInterface);
        }
    }
    method startAll_0() {
        {
            my $index = $!jf_bannerList.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            my $advertisementProcessorInterface = $!jf_bannerList.jf_objectArray[$index];
            $advertisementProcessorInterface.start_0();
        }
        }
    }
    method stopAllBanner_0() {
        {
            my $index = $!jf_bannerList.size_0();
            loop (; (JR.inc('INT', $index, -1) >= 0); ) {
            my $advertisementProcessorInterface = $!jf_bannerList.jf_objectArray[$index];
            $advertisementProcessorInterface.stop_0();
        }
        }
    }
    method getBanner_1($index is copy) {
        my $advertisementProcessorInterface = $!jf_bannerList.jf_objectArray[$index];
        return $advertisementProcessorInterface;
    }
    method stopAll_0() {
        self.stopAllBanner_0();
        self.stopAllPage_0();
    }
}


JR.register('org::allbinary::business::advertisement::Advertisements', org::allbinary::business::advertisement::Advertisements);

