# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelper;
my $jci_StoreFrontHelper;

class admin::taghelpers::StoreFrontHelper is admin::taghelpers::TagHelper {
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_currentLocation is rw = Any;
    has $.jf_currentHomeLocation is rw = Any;

    submethod TWEAK() { $jci_StoreFrontHelper or admin::taghelpers::StoreFrontHelper.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontHelper;
        $jci_StoreFrontHelper = True;
        admin::taghelpers::TagHelper.jclinit;
    }

    method initFields_StoreFrontHelper() {
        self;
    }
    method jinit_StoreFrontHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_TagHelper_0();
        self.initFields_StoreFrontHelper();
        my $storeName = $hashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        if ((($storeName).defined)) {
            $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
            $!jf_currentLocation = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE, '%20').all_1((JR.s($!jf_storeFrontInterface.getCurrentHostName_0()) ~ JR.s($!jf_storeFrontInterface.getCurrentHostNamePath_0())));
            $!jf_currentHomeLocation = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE, '%20').all_1((JR.s($!jf_storeFrontInterface.getCurrentHomeHostName_0()) ~ JR.s($!jf_storeFrontInterface.getCurrentHomeHostNamePath_0())));
        } else {
            my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
            $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFront').new.jinit_StoreFront_0();
            $!jf_currentLocation = $stringUtil.jf_EMPTY_STRING;
            $!jf_currentHomeLocation = $stringUtil.jf_EMPTY_STRING;
        }
        self;
    }
    method getCurrentLocation_0() {
        return $!jf_currentLocation;
    }
    method getCurrentHomeLocation_0() {
        return $!jf_currentHomeLocation;
    }
}


JR.register('admin::taghelpers::StoreFrontHelper', admin::taghelpers::StoreFrontHelper);

