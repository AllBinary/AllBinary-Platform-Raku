# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root.store.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::properties::root::store::RootStoreCategoryProperties;
my $jci_RootStoreThemeCategoryProperties;

class org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties is org::allbinary::business::category::properties::root::store::RootStoreCategoryProperties {

    submethod TWEAK() { $jci_RootStoreThemeCategoryProperties or org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties.jclinit; }

    method jclinit() {
        return if $jci_RootStoreThemeCategoryProperties;
        $jci_RootStoreThemeCategoryProperties = True;
        org::allbinary::business::category::properties::root::store::RootStoreCategoryProperties.jclinit;
    }

    method initFields_RootStoreThemeCategoryProperties() {
        self;
    }
    method jinit_RootStoreThemeCategoryProperties_1($transformInfoInterface is copy) {
        self.jinit_RootStoreCategoryProperties_1($transformInfoInterface);
        self.initFields_RootStoreThemeCategoryProperties();
        self;
    }
    multi method jinit_RootStoreThemeCategoryProperties_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $abPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        self.jinit_RootStoreCategoryProperties_2($transformInfoInterface, $abPath);
        self.initFields_RootStoreThemeCategoryProperties();
        self;
    }
    multi method jinit_RootStoreThemeCategoryProperties_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_RootStoreCategoryProperties_2($transformInfoInterface, $node);
        self.initFields_RootStoreThemeCategoryProperties();
        self;
    }
    multi method jinit_RootStoreThemeCategoryProperties_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $categoryPropertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_RootStoreCategoryProperties_2($transformInfoInterface, $categoryPropertiesHashMap);
        self.initFields_RootStoreThemeCategoryProperties();
        self;
    }
    method initPath_0() {
        my $transformInfoHttpStoreInterface = self.jf_transformInfoInterface;
        my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($transformInfoHttpStoreInterface.getStoreName_0());
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
        $stringBuffer.append_1($storeFrontInterface.getName_0());
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_THEMEPATH);
        my $abPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        my $httpServletRequest = $transformInfoHttpStoreInterface.getPageContext_0().getRequest_0();
        self.jf_webAppAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.str($httpServletRequest.getContextPath_0()) ~ JR.s($abPath.toString_0())), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.setRootFilePath_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s($abPath.toString_0())), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING));
    }
}


JR.register('org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties', org::allbinary::business::category::properties::root::store::theme::RootStoreThemeCategoryProperties);

