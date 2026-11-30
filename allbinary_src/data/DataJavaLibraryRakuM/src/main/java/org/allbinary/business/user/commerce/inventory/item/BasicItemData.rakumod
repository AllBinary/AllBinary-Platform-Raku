# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicItemData;
my $jsf_BasicItemData__instance = Any;

class org::allbinary::business::user::commerce::inventory::item::BasicItemData is java::lang::Object {
    has $.jf_ITEM is rw = Any;
    has $.jf_TOTAL is rw = Any;
    has $.jf_ID is rw = Any;
    has $.jf_NUMBER is rw = Any;
    has $.jf_INBASKETS is rw = Any;
    has $.jf_WEIGHT is rw = Any;
    has $.jf_NEWORUSED is rw = Any;
    has $.jf_SUMMARY is rw = Any;
    has $.jf_DISTRIBUTOR is rw = Any;
    has $.jf_IDUSEDBYDISTRIBUTOR is rw = Any;
    has $.jf_PRODUCEDBY is rw = Any;
    has $.jf_PRODUCTIONDATE is rw = Any;
    has $.jf_STARTPRODUCTIONDATE is rw = Any;
    has $.jf_DESCRIPTION is rw = Any;
    has $.jf_KEYWORDS is rw = Any;
    has $.jf_CATEGORY is rw = Any;
    has $.jf_TYPE is rw = Any;
    has $.jf_IMAGE is rw = Any;
    has $.jf_SMALLIMAGE is rw = Any;
    has $.jf_MEDIUMIMAGE is rw = Any;
    has $.jf_LARGEIMAGE is rw = Any;
    has $.jf_PRICE is rw = Any;
    has $.jf_COMMENT is rw = Any;
    has $.jf_CUSTOMS is rw = Any;
    has $.jf_DOWNLOADS is rw = Any;
    has $.jf_GROUPS is rw = Any;
    has $.jf_OPTIONS is rw = Any;
    has $.jf_PERMISSIONS is rw = Any;
    has $.jf_SPECIALS is rw = Any;

    submethod TWEAK() { $jci_BasicItemData or org::allbinary::business::user::commerce::inventory::item::BasicItemData.jclinit; }

    method jclinit() {
        return if $jci_BasicItemData;
        $jci_BasicItemData = True;
        $jsf_BasicItemData__instance = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').new.jinit_BasicItemData_0();
    }
    method jsget_instance() is rw { $jci_BasicItemData or org::allbinary::business::user::commerce::inventory::item::BasicItemData.jclinit; $jsf_BasicItemData__instance }

    method initFields_BasicItemData() {
        $!jf_ITEM = 'BASICITEM';
        $!jf_TOTAL = 'BASICITEM_TOTAL';
        $!jf_ID = 'BASICITEM_ID';
        $!jf_NUMBER = 'BASICITEM_NUMBER';
        $!jf_INBASKETS = 'BASICITEM_IN_BASKETS';
        $!jf_WEIGHT = 'BASICITEM_WEIGHT';
        $!jf_NEWORUSED = 'BASICITEM_NEW_OR_USED';
        $!jf_SUMMARY = 'BASICITEM_SUMMARY';
        $!jf_DISTRIBUTOR = 'BASICITEM_DISTRIBUTOR';
        $!jf_IDUSEDBYDISTRIBUTOR = 'BASICITEM_IDUSEDBYDISTRIBUTOR';
        $!jf_PRODUCEDBY = 'BASICITEM_PRODUCEDBY';
        $!jf_PRODUCTIONDATE = 'BASICITEM_PRODUCTIONDATE';
        $!jf_STARTPRODUCTIONDATE = 'BASICITEM_STARTPRODUCTIONDATE';
        $!jf_DESCRIPTION = 'BASICITEM_DESCRIPTION';
        $!jf_KEYWORDS = 'BASICITEM_KEYWORDS';
        $!jf_CATEGORY = 'BASICITEM_CATEGORY';
        $!jf_TYPE = 'BASICITEM_TYPE';
        $!jf_IMAGE = 'BASICITEM_IMG';
        $!jf_SMALLIMAGE = 'BASICITEM_SMALL_IMG';
        $!jf_MEDIUMIMAGE = 'BASICITEM_MEDIUM_IMG';
        $!jf_LARGEIMAGE = 'BASICITEM_LARGE_IMG';
        $!jf_PRICE = 'BASICITEM_PRICE';
        $!jf_COMMENT = 'BASICITEM_COMMENT';
        $!jf_CUSTOMS = 'BASICITEM_CUSTOMS';
        $!jf_DOWNLOADS = 'BASICITEM_DOWNLOADS';
        $!jf_GROUPS = 'BASICITEM_GROUPS';
        $!jf_OPTIONS = 'BASICITEM_OPTIONS';
        $!jf_PERMISSIONS = 'BASICITEM_PERMISSIONS';
        $!jf_SPECIALS = 'BASICITEM_SPECIALS';
        self;
    }

    method jinit_BasicItemData_0() {
        self.jinit_Object_0();
        self.initFields_BasicItemData();
        self;
    }
    method getInstance_0() {
        $jci_BasicItemData or org::allbinary::business::user::commerce::inventory::item::BasicItemData.jclinit;
        return $jsf_BasicItemData__instance;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::BasicItemData', org::allbinary::business::user::commerce::inventory::item::BasicItemData);

