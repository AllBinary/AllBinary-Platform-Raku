# Generated Code Do Not Modify
# package org.allbinary.business.category.properties.root
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::properties::root::RootCategoryPropertiesInterface;
my $jci_RootCategoryPropertiesAbstract;

class org::allbinary::business::category::properties::root::RootCategoryPropertiesAbstract is java::lang::Object does org::allbinary::business::category::properties::root::RootCategoryPropertiesInterface {
    has $.jf_category is rw = Any;
    has $.jf_fileName is rw = Any;

    submethod TWEAK() { $jci_RootCategoryPropertiesAbstract or org::allbinary::business::category::properties::root::RootCategoryPropertiesAbstract.jclinit; }

    method jclinit() {
        return if $jci_RootCategoryPropertiesAbstract;
        $jci_RootCategoryPropertiesAbstract = True;
    }

    method initFields_RootCategoryPropertiesAbstract() {
        $!jf_category = JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_ROOTCATEGORY;
        $!jf_fileName = (JR.s((JR.s($!jf_category) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP))) ~ JR.s(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_UNCRYPTED_EXTENSION));
        self;
    }
    method jinit_RootCategoryPropertiesAbstract_0() {
        self.jinit_Object_0();
        self.initFields_RootCategoryPropertiesAbstract();
        self;
    }
    method getKey_0() {
        return self.getValue_0();
    }
    method getValue_0() {
        return $!jf_category;
    }
    method setValue_1($value is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Value Allowed'));
    }
    multi method setRootFilePath_1($value is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    multi method setRootFilePath_1($value is copy where { !.defined || $_ ~~ Str }) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Value Allowed'));
    }
    method getRootFilePath_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Value Allowed'));
    }
    method isRealRoot_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No A Real Root'));
    }
    method isRoot_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Root but not implemented'));
    }
    method getWebAppPath_1($categoryHierarchyInterface is copy) {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not Root'));
    }
    method getPath_1($categoryHierarchyInterface is copy) {
        return JR.c('org::allbinary::logic::io::path::AbPath').createAbPath_0();
    }
    method getFileName_0() {
        return $!jf_fileName;
    }
    method isValid_0() {
        return True;
    }
    method toHashMap_0() {
        my $categoryHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $categoryHashMap.put_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME, $!jf_category);
        return $categoryHashMap;
    }
    method toVector_0() {
        my $categoryVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $categoryVector.add_1($!jf_category);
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
}


JR.register('org::allbinary::business::category::properties::root::RootCategoryPropertiesAbstract', org::allbinary::business::category::properties::root::RootCategoryPropertiesAbstract);

