# Generated Code Do Not Modify
# package org.allbinary.business.category
use v6.d;
need JR;
need java::lang::Object;
my $jci_CategoryData;
my $jsf_CategoryData__instance = Any;

class org::allbinary::business::category::CategoryData is java::lang::Object {
    has $.jf_PARENT is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_PATH is rw = Any;
    has $.jf_LABEL is rw = Any;
    has $.jf_VIEW is rw = Any;
    has $.jf_LEVEL is rw = Any;
    has $.jf_REQUEST is rw = Any;
    has $.jf_ROOTCATEGORY is rw = Any;
    has $.jf_UNCRYPTED_EXTENSION is rw = Any;
    has $.jf_ENCRYPTED_EXTENSION is rw = Any;

    submethod TWEAK() { $jci_CategoryData or org::allbinary::business::category::CategoryData.jclinit; }

    method jclinit() {
        return if $jci_CategoryData;
        $jci_CategoryData = True;
        $jsf_CategoryData__instance = JR.c('org::allbinary::business::category::CategoryData').new.jinit_CategoryData_0();
    }
    method jsget_instance() is rw { $jci_CategoryData or org::allbinary::business::category::CategoryData.jclinit; $jsf_CategoryData__instance }

    method initFields_CategoryData() {
        $!jf_PARENT = 'CATEGORY_PARENT';
        $!jf_NAME = 'CATEGORY_NAME';
        $!jf_PATH = 'CATEGORY_PATH';
        $!jf_LABEL = 'CATEGORY_LABEL';
        $!jf_VIEW = 'CATEGORY_VIEW_CATEGORY';
        $!jf_LEVEL = 'CATEGORY_LEVEL';
        $!jf_REQUEST = 'request';
        $!jf_ROOTCATEGORY = 'Category';
        $!jf_UNCRYPTED_EXTENSION = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0().jf_UNCRYPTED_EXTENSION;
        $!jf_ENCRYPTED_EXTENSION = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0().jf_ENCRYPTED_EXTENSION;
        self;
    }
    method getInstance_0() {
        $jci_CategoryData or org::allbinary::business::category::CategoryData.jclinit;
        return $jsf_CategoryData__instance;
    }
    method jinit_CategoryData_0() {
        self.jinit_Object_0();
        self.initFields_CategoryData();
        self;
    }
}


JR.register('org::allbinary::business::category::CategoryData', org::allbinary::business::category::CategoryData);

