# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root.store
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::properties::root::RootCategoryPropertiesInterface;
need org::allbinary::business::category::properties::CategoryPropertiesInterface;
my $jci_RootStoreCategoryProperties;

class org::allbinary::business::category::properties::root::store::RootStoreCategoryProperties is java::lang::Object does org::allbinary::business::category::properties::root::RootCategoryPropertiesInterface does org::allbinary::business::category::properties::CategoryPropertiesInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_pathData is rw = Any;
    has $.jf_fileAbPath is rw = Any;
    has $.jf_abPath is rw = Any;
    has $.jf_category is rw = Any;
    has $.jf_isRealRoot is rw = False;
    has $.jf_webAppAbPath is rw = Any;
    has $.jf_transformInfoInterface is rw = Any;

    submethod TWEAK() { $jci_RootStoreCategoryProperties or org::allbinary::business::category::properties::root::store::RootStoreCategoryProperties.jclinit; }

    method jclinit() {
        return if $jci_RootStoreCategoryProperties;
        $jci_RootStoreCategoryProperties = True;
    }

    method initFields_RootStoreCategoryProperties() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_pathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
        self;
    }
    method jinit_RootStoreCategoryProperties_1($transformInfoInterface is copy) {
        self.jinit_Object_0();
        self.initFields_RootStoreCategoryProperties();
        $!jf_transformInfoInterface = $transformInfoInterface;
        $!jf_abPath = JR.c('org::allbinary::logic::io::path::AbPath').createAbPath_0();
        $!jf_category = JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_ROOTCATEGORY;
        $!jf_isRealRoot = True;
        self.initPath_0();
        self.log_0();
        self;
    }
    multi method jinit_RootStoreCategoryProperties_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $categoryAbPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        self.jinit_Object_0();
        self.initFields_RootStoreCategoryProperties();
        $!jf_transformInfoInterface = $transformInfoInterface;
        $!jf_abPath = $categoryAbPath;
        $!jf_category = $!jf_pathData.getNameFromPath_1($categoryAbPath.toString_0());
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_category)) {
            $!jf_isRealRoot = True;
            $!jf_category = JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_ROOTCATEGORY;
        }
        self.initPath_0();
        self.log_0();
        self;
    }
    multi method jinit_RootStoreCategoryProperties_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_RootStoreCategoryProperties();
        $!jf_transformInfoInterface = $transformInfoInterface;
        my $categoryPath = JR.c('org::allbinary::business::category::CategoryUtil').getNameFromNode_1($node);
        $!jf_abPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($categoryPath, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_category = $!jf_pathData.getNameFromPath_1($categoryPath);
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_category)) {
            $!jf_isRealRoot = True;
            $!jf_category = JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_ROOTCATEGORY;
        }
        self.initPath_0();
        self.log_0();
        self;
    }
    multi method jinit_RootStoreCategoryProperties_2($transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $categoryPropertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_RootStoreCategoryProperties();
        $!jf_transformInfoInterface = $transformInfoInterface;
        my $categoryPath = JR.newString($categoryPropertiesHashMap.get_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME));
        $!jf_abPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($categoryPath, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_category = $!jf_pathData.getNameFromPath_1($categoryPath);
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_category)) {
            $!jf_isRealRoot = True;
            $!jf_category = JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_ROOTCATEGORY;
        }
        self.initPath_0();
        self.log_0();
        self;
    }
    method initPath_0() {
        my $transformInfoHttpStoreInterface = $!jf_transformInfoInterface;
        my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($transformInfoHttpStoreInterface.getStoreName_0());
        my $postPath = (JR.s($storeFrontInterface.getCurrentHostNamePath_0()) ~ JR.s($storeFrontInterface.getCategoryPath_0()));
        my $httpServletRequest = $transformInfoHttpStoreInterface.getPageContext_0().getRequest_0();
        $!jf_webAppAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.str($httpServletRequest.getContextPath_0()) ~ JR.s($postPath)), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.setRootFilePath_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s($postPath)), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING));
    }
    method isRealRoot_0() {
        return $!jf_isRealRoot;
    }
    method isRoot_0() {
        return True;
    }
    method getKey_0() {
        return self.getValue_0();
    }
    method setPath_1($path is copy) {
        $!jf_abPath = $path;
    }
    method setRootFilePath_1($value is copy) {
        $!jf_fileAbPath = $value;
    }
    method getRootFilePath_0() {
        return $!jf_fileAbPath;
    }
    method getValue_0() {
        return $!jf_category;
    }
    method getWebAppPath_0() {
        return $!jf_webAppAbPath;
    }
    method getPath_1($categoryHierarchyInterface is copy) {
        return $!jf_abPath;
    }
    method getFileName_0() {
        return (JR.s((JR.str(self.getValue_0()) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP))) ~ JR.s(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_UNCRYPTED_EXTENSION));
    }
    method setValue_1($value is copy) {
        $!jf_category = $value;
    }
    method isValid_0() {
        return True;
    }
    method toHashMap_0() {
        my $categoryHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $categoryHashMap.put_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME, self.getValue_0());
        return $categoryHashMap;
    }
    method toVector_0() {
        my $categoryVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $categoryVector.add_1(self.getValue_0());
        return $categoryVector;
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
    method validationInfo_0() {
        return Any;
    }
    method log_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_CATEGORY)) {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('filePath = ').append_1($!jf_fileAbPath.toString_0()).append_1("\npath = ").append_1($!jf_abPath.toString_0()).append_1("\ncategory = ").append_1($!jf_category).toString_0(), self, 'log()');
        }
    }
}


JR.register('org::allbinary::business::category::properties::root::store::RootStoreCategoryProperties', org::allbinary::business::category::properties::root::store::RootStoreCategoryProperties);

