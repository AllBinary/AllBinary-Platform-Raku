# Generated Code Do Not Modify
# package org.allbinary.business.advertisement.search.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::advertisement::search::category::AdvertisementCategoryInterface;
my $jci_BasicAdvertisementCategory;

class org::allbinary::business::advertisement::search::category::BasicAdvertisementCategory is java::lang::Object does org::allbinary::business::advertisement::search::category::AdvertisementCategoryInterface {
    has $.jf_categoryId is rw = Any;

    submethod TWEAK() { $jci_BasicAdvertisementCategory or org::allbinary::business::advertisement::search::category::BasicAdvertisementCategory.jclinit; }

    method jclinit() {
        return if $jci_BasicAdvertisementCategory;
        $jci_BasicAdvertisementCategory = True;
    }

    method initFields_BasicAdvertisementCategory() {
        self;
    }
    method jinit_BasicAdvertisementCategory_1($categoryId is copy) {
        self.jinit_Object_0();
        self.initFields_BasicAdvertisementCategory();
        $!jf_categoryId = $categoryId;
        self;
    }
    method toString_0() {
        return $!jf_categoryId;
    }
}


JR.register('org::allbinary::business::advertisement::search::category::BasicAdvertisementCategory', org::allbinary::business::advertisement::search::category::BasicAdvertisementCategory);

