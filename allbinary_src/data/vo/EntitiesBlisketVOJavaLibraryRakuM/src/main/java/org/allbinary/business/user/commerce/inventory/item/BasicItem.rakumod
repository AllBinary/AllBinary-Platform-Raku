# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::inventory::item::ItemInterface;
my $jci_BasicItem;

class org::allbinary::business::user::commerce::inventory::item::BasicItem is java::lang::Object does org::allbinary::business::user::commerce::inventory::item::ItemInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_itemId is rw = Any;
    has $.jf_number is rw = Any;
    has $.jf_inBaskets is rw = Any;
    has $.jf_weight is rw = Any;
    has $.jf_enabled is rw = Any;
    has $.jf_newOrUsed is rw = Any;
    has $.jf_summary is rw = Any;
    has $.jf_distributor is rw = Any;
    has $.jf_idUsedByDistributor is rw = Any;
    has $.jf_producedBy is rw = Any;
    has $.jf_productionDate is rw = Any;
    has $.jf_startProductionDate is rw = Any;
    has $.jf_description is rw = Any;
    has $.jf_keywords is rw = Any;
    has $.jf_category is rw = Any;
    has $.jf_type is rw = Any;
    has $.jf_smallImage is rw = Any;
    has $.jf_mediumImage is rw = Any;
    has $.jf_largeImage is rw = Any;
    has $.jf_price is rw = Any;
    has $.jf_comment is rw = Any;
    has $.jf_customs is rw = Any;
    has $.jf_downloads is rw = Any;
    has $.jf_groups is rw = Any;
    has $.jf_options is rw = Any;
    has $.jf_permissions is rw = Any;
    has $.jf_specials is rw = Any;
    has $.jf_downloadable is rw = False;
    has $.jf_timeEntered is rw = Any;
    has $.jf_lastModified is rw = Any;

    submethod TWEAK() { $jci_BasicItem or org::allbinary::business::user::commerce::inventory::item::BasicItem.jclinit; }

    method jclinit() {
        return if $jci_BasicItem;
        $jci_BasicItem = True;
    }

    method initFields_BasicItem() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_BasicItem_1($itemHashMap is copy) {
        self.jinit_Object_0();
        self.initFields_BasicItem();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'Constructor(HashMap)');
        }
        $!jf_itemId = $itemHashMap.get_1($!jf_basicItemData.jf_ID);
        $!jf_number = $itemHashMap.get_1($!jf_basicItemData.jf_NUMBER);
        $!jf_inBaskets = $itemHashMap.get_1($!jf_basicItemData.jf_INBASKETS);
        $!jf_weight = $itemHashMap.get_1($!jf_basicItemData.jf_WEIGHT);
        $!jf_enabled = $itemHashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE);
        $!jf_newOrUsed = $itemHashMap.get_1($!jf_basicItemData.jf_NEWORUSED);
        $!jf_summary = $itemHashMap.get_1($!jf_basicItemData.jf_SUMMARY);
        $!jf_distributor = $itemHashMap.get_1($!jf_basicItemData.jf_DISTRIBUTOR);
        $!jf_idUsedByDistributor = $itemHashMap.get_1($!jf_basicItemData.jf_IDUSEDBYDISTRIBUTOR);
        $!jf_producedBy = $itemHashMap.get_1($!jf_basicItemData.jf_PRODUCEDBY);
        $!jf_productionDate = $itemHashMap.get_1($!jf_basicItemData.jf_PRODUCTIONDATE);
        $!jf_startProductionDate = $itemHashMap.get_1($!jf_basicItemData.jf_STARTPRODUCTIONDATE);
        $!jf_description = $itemHashMap.get_1($!jf_basicItemData.jf_DESCRIPTION);
        $!jf_keywords = $itemHashMap.get_1($!jf_basicItemData.jf_KEYWORDS);
        $!jf_category = $itemHashMap.get_1($!jf_basicItemData.jf_CATEGORY);
        $!jf_type = $itemHashMap.get_1($!jf_basicItemData.jf_TYPE);
        $!jf_smallImage = $itemHashMap.get_1($!jf_basicItemData.jf_SMALLIMAGE);
        $!jf_mediumImage = $itemHashMap.get_1($!jf_basicItemData.jf_MEDIUMIMAGE);
        $!jf_largeImage = $itemHashMap.get_1($!jf_basicItemData.jf_LARGEIMAGE);
        $!jf_timeEntered = $itemHashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED);
        $!jf_lastModified = $itemHashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED);
        $!jf_price = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_1($itemHashMap.get_1($!jf_basicItemData.jf_PRICE));
        $!jf_comment = $itemHashMap.get_1($!jf_basicItemData.jf_COMMENT);
        $!jf_customs = $itemHashMap.get_1($!jf_basicItemData.jf_CUSTOMS);
        self.setDownloads_1($itemHashMap.get_1($!jf_basicItemData.jf_DOWNLOADS));
        $!jf_groups = $itemHashMap.get_1($!jf_basicItemData.jf_GROUPS);
        $!jf_options = $itemHashMap.get_1($!jf_basicItemData.jf_OPTIONS);
        $!jf_permissions = $itemHashMap.get_1($!jf_basicItemData.jf_PERMISSIONS);
        $!jf_specials = $itemHashMap.get_1($!jf_basicItemData.jf_SPECIALS);
        self;
    }
    method jinit_BasicItem_0() {
        self.jinit_Object_0();
        self.initFields_BasicItem();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        my $EMPTY = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_itemId = JR.c('org::allbinary::data::generator::ProductIdGenerator').new.jinit_ProductIdGenerator_0().getNext_0();
        $!jf_number = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO;
        $!jf_inBaskets = $EMPTY;
        $!jf_weight = $EMPTY;
        $!jf_enabled = $EMPTY;
        $!jf_newOrUsed = $EMPTY;
        $!jf_summary = $EMPTY;
        $!jf_distributor = $EMPTY;
        $!jf_idUsedByDistributor = $EMPTY;
        $!jf_producedBy = $EMPTY;
        $!jf_productionDate = $EMPTY;
        $!jf_startProductionDate = $EMPTY;
        $!jf_description = $EMPTY;
        $!jf_keywords = $EMPTY;
        $!jf_category = $EMPTY;
        $!jf_type = $EMPTY;
        $!jf_smallImage = $EMPTY;
        $!jf_mediumImage = $EMPTY;
        $!jf_largeImage = $EMPTY;
        $!jf_timeEntered = $EMPTY;
        $!jf_lastModified = $EMPTY;
        $!jf_price = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
        $!jf_comment = $EMPTY;
        $!jf_customs = $EMPTY;
        self.setDownloads_1($EMPTY);
        $!jf_groups = $EMPTY;
        $!jf_options = $EMPTY;
        $!jf_permissions = $EMPTY;
        $!jf_specials = $EMPTY;
        self;
    }
    method setId_1($itemId is copy) {
        $!jf_itemId = $itemId;
    }
    method setNumber_1($number is copy) {
        $!jf_number = $number;
    }
    method setInBaskets_1($value is copy) {
        $!jf_inBaskets = $value;
    }
    method setWeight_1($value is copy) {
        $!jf_weight = $value;
    }
    method setNewOrUsed_1($value is copy) {
        $!jf_newOrUsed = $value;
    }
    method setSummary_1($value is copy) {
        $!jf_summary = $value;
    }
    method setDistributor_1($value is copy) {
        $!jf_distributor = $value;
    }
    method setIdUsedByDistributor_1($value is copy) {
        $!jf_idUsedByDistributor = $value;
    }
    method setProducedBy_1($value is copy) {
        $!jf_producedBy = $value;
    }
    method setProductionDate_1($value is copy) {
        $!jf_productionDate = $value;
    }
    method setStartProductionDate_1($value is copy) {
        $!jf_startProductionDate = $value;
    }
    method setDescription_1($value is copy) {
        $!jf_description = $value;
    }
    method setKeywords_1($value is copy) {
        $!jf_keywords = $value;
    }
    method setCategory_1($value is copy) {
        $!jf_category = $value;
    }
    method setType_1($value is copy) {
        $!jf_type = $value;
    }
    method setSmallImage_1($value is copy) {
        $!jf_smallImage = $value;
    }
    method setMediumImage_1($value is copy) {
        $!jf_mediumImage = $value;
    }
    method setLargeImage_1($value is copy) {
        $!jf_largeImage = $value;
    }
    method setTimeEntered_1($value is copy) {
        $!jf_timeEntered = $value;
    }
    method setLastModified_1($value is copy) {
        $!jf_lastModified = $value;
    }
    method setPrice_1($value is copy) {
        $!jf_price = $value;
    }
    method setComment_1($value is copy) {
        $!jf_comment = $value;
    }
    method setCustoms_1($value is copy) {
        $!jf_customs = $value;
    }
    method setDownloads_1($value is copy) {
        $!jf_downloads = $value;
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($!jf_downloads))) {
            my $downloadInteger = JR.c('java::lang::Integer').valueOf_1($!jf_downloads);
            if (($downloadInteger.intValue_0() != 0)) {
                self.setDownloadable_1(True);
            }
        }
    }
    method setGroups_1($value is copy) {
        $!jf_groups = $value;
    }
    method setOptions_1($value is copy) {
        $!jf_options = $value;
    }
    method setPermissions_1($value is copy) {
        $!jf_permissions = $value;
    }
    method setSpecials_1($value is copy) {
        $!jf_specials = $value;
    }
    method setEnabled_1($value is copy) {
        $!jf_enabled = $value;
    }
    method getId_0() {
        return $!jf_itemId;
    }
    method getNumber_0() {
        return $!jf_number;
    }
    method getInBaskets_0() {
        return $!jf_inBaskets;
    }
    method getWeight_0() {
        return $!jf_weight;
    }
    method getNewOrUsed_0() {
        return $!jf_newOrUsed;
    }
    method getSummary_0() {
        return $!jf_summary;
    }
    method getDistributor_0() {
        return $!jf_distributor;
    }
    method getIdUsedByDistributor_0() {
        return $!jf_idUsedByDistributor;
    }
    method getProducedBy_0() {
        return $!jf_producedBy;
    }
    method getProductionDate_0() {
        return $!jf_productionDate;
    }
    method getStartProductionDate_0() {
        return $!jf_startProductionDate;
    }
    method getDescription_0() {
        return $!jf_description;
    }
    method getKeywords_0() {
        return $!jf_keywords;
    }
    method getCategory_0() {
        return $!jf_category;
    }
    method getType_0() {
        return $!jf_type;
    }
    method getSmallImage_0() {
        return $!jf_smallImage;
    }
    method getMediumImage_0() {
        return $!jf_mediumImage;
    }
    method getLargeImage_0() {
        return $!jf_largeImage;
    }
    method getTimeEntered_0() {
        return $!jf_timeEntered;
    }
    method getLastModified_0() {
        return $!jf_lastModified;
    }
    method getPrice_0() {
        return $!jf_price;
    }
    method getComment_0() {
        return $!jf_comment;
    }
    method getCustoms_0() {
        return $!jf_customs;
    }
    method getDownloads_0() {
        return $!jf_downloads;
    }
    method getGroups_0() {
        return $!jf_groups;
    }
    method getOptions_0() {
        return $!jf_options;
    }
    method getPermissions_0() {
        return $!jf_permissions;
    }
    method getSpecials_0() {
        return $!jf_specials;
    }
    method setDownloadable_1($downloadable is copy) {
        $!jf_downloadable = $downloadable;
    }
    method isDownloadable_0() {
        return $!jf_downloadable;
    }
    method getEnabled_0() {
        return $!jf_enabled;
    }
    method getTotal_0() {
        my $itemTotal = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_1($!jf_price);
        $itemTotal.multiply_1($!jf_number.intValue_0());
        return $itemTotal;
    }
    method toHashMap_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'toHashMap');
        }
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2($!jf_basicItemData.jf_ID, $!jf_itemId);
        $hashMap.put_2($!jf_basicItemData.jf_NUMBER, $!jf_number);
        $hashMap.put_2($!jf_basicItemData.jf_INBASKETS, $!jf_inBaskets);
        $hashMap.put_2($!jf_basicItemData.jf_WEIGHT, $!jf_weight);
        $hashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE, $!jf_enabled);
        $hashMap.put_2($!jf_basicItemData.jf_NEWORUSED, $!jf_newOrUsed);
        $hashMap.put_2($!jf_basicItemData.jf_SUMMARY, $!jf_summary);
        $hashMap.put_2($!jf_basicItemData.jf_DISTRIBUTOR, $!jf_distributor);
        $hashMap.put_2($!jf_basicItemData.jf_IDUSEDBYDISTRIBUTOR, $!jf_idUsedByDistributor);
        $hashMap.put_2($!jf_basicItemData.jf_PRODUCEDBY, $!jf_producedBy);
        $hashMap.put_2($!jf_basicItemData.jf_PRODUCTIONDATE, $!jf_productionDate);
        $hashMap.put_2($!jf_basicItemData.jf_STARTPRODUCTIONDATE, $!jf_startProductionDate);
        $hashMap.put_2($!jf_basicItemData.jf_DESCRIPTION, $!jf_description);
        $hashMap.put_2($!jf_basicItemData.jf_KEYWORDS, $!jf_keywords);
        $hashMap.put_2($!jf_basicItemData.jf_CATEGORY, $!jf_category);
        $hashMap.put_2($!jf_basicItemData.jf_TYPE, $!jf_type);
        $hashMap.put_2($!jf_basicItemData.jf_SMALLIMAGE, $!jf_smallImage);
        $hashMap.put_2($!jf_basicItemData.jf_MEDIUMIMAGE, $!jf_mediumImage);
        $hashMap.put_2($!jf_basicItemData.jf_LARGEIMAGE, $!jf_largeImage);
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = $calendar.getTimeInMillis_0().toString_0();
        $hashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED, $time);
        $hashMap.put_2($!jf_basicItemData.jf_PRICE, $!jf_price.toString_0());
        $hashMap.put_2($!jf_basicItemData.jf_COMMENT, $!jf_comment);
        $hashMap.put_2($!jf_basicItemData.jf_CUSTOMS, $!jf_customs);
        $hashMap.put_2($!jf_basicItemData.jf_DOWNLOADS, self.getDownloads_0());
        $hashMap.put_2($!jf_basicItemData.jf_GROUPS, $!jf_groups);
        $hashMap.put_2($!jf_basicItemData.jf_OPTIONS, $!jf_options);
        $hashMap.put_2($!jf_basicItemData.jf_PERMISSIONS, $!jf_permissions);
        $hashMap.put_2($!jf_basicItemData.jf_SPECIALS, $!jf_specials);
        return $hashMap;
    }
    method toVector_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'toVector');
        }
        my $values = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $values.add_1($!jf_itemId);
        $values.add_1($!jf_number);
        $values.add_1($!jf_inBaskets);
        $values.add_1($!jf_weight);
        $values.add_1($!jf_enabled);
        $values.add_1($!jf_newOrUsed);
        $values.add_1($!jf_summary);
        $values.add_1($!jf_distributor);
        $values.add_1($!jf_idUsedByDistributor);
        $values.add_1($!jf_producedBy);
        $values.add_1($!jf_productionDate);
        $values.add_1($!jf_startProductionDate);
        $values.add_1($!jf_description);
        $values.add_1($!jf_keywords);
        $values.add_1($!jf_category);
        $values.add_1($!jf_type);
        $values.add_1(self.getSmallImage_0());
        $values.add_1(self.getMediumImage_0());
        $values.add_1(self.getLargeImage_0());
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = $calendar.getTimeInMillis_0().toString_0();
        $values.add_1($time);
        $values.add_1($time);
        $values.add_1($!jf_price.toString_0());
        $values.add_1($!jf_comment);
        $values.add_1($!jf_customs);
        $values.add_1(self.getDownloads_0());
        $values.add_1($!jf_groups);
        $values.add_1($!jf_options);
        $values.add_1($!jf_permissions);
        $values.add_1($!jf_specials);
        return $values;
    }
    method getKey_0() {
        return self.getId_0();
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::BasicItem', org::allbinary::business::user::commerce::inventory::item::BasicItem);

