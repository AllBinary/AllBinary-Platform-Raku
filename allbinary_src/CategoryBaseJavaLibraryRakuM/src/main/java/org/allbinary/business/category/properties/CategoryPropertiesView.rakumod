# Generated Code Do Not Modify
# package org.allbinary.business.category.properties
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_CategoryPropertiesView;

class org::allbinary::business::category::properties::CategoryPropertiesView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_categoryPropertiesInterface is rw = Any;

    submethod TWEAK() { $jci_CategoryPropertiesView or org::allbinary::business::category::properties::CategoryPropertiesView.jclinit; }

    method jclinit() {
        return if $jci_CategoryPropertiesView;
        $jci_CategoryPropertiesView = True;
    }

    method initFields_CategoryPropertiesView() {
        self;
    }
    method jinit_CategoryPropertiesView_1($categoryPropertiesInterface is copy) {
        self.jinit_Object_0();
        self.initFields_CategoryPropertiesView();
        $!jf_categoryPropertiesInterface = $categoryPropertiesInterface;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $categoryNode = $document.createElement_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME);
        my $newCategoryNode = $categoryNode;
        $newCategoryNode.setAttribute_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_LABEL, $!jf_categoryPropertiesInterface.getValue_0());
        return $categoryNode;
    }
}


JR.register('org::allbinary::business::category::properties::CategoryPropertiesView', org::allbinary::business::category::properties::CategoryPropertiesView);

