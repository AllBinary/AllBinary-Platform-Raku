# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.campaign.internal
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntityInterface;
my $jci_AdvertisementCampaignInternalEntity;

class org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_AdvertisementCampaignInternalEntity or org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntity.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementCampaignInternalEntity;
        $jci_AdvertisementCampaignInternalEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_AdvertisementCampaignInternalEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'adCampaignInternal';
        self;
    }
    method jinit_AdvertisementCampaignInternalEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_AdvertisementCampaignInternalEntity();
        self.setTableName_1($!jf_tableName);
        self;
    }
    method delete_1($value is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $value);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_commonStrings.jf_delete);
            }
            CATCH { default {
                my $jcaughtN73632 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73632, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73632;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_delete, $e);
            }
                } else {
                    JR.throw($jcaughtN73632);
                }
            } }
        }
    }
    method getCampaignsInStore_1($storeName is copy) {
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $keysAndValues.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $storeName);
        my $hashMapVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($keysAndValues);
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $hashMapVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $hashMap = $hashMapVector.get_1($index);
            if ((($hashMap).defined)) {
                $vector.add_1(JR.c('org::allbinary::business::advertisement::campaign::AdvertisementCampaign').new.jinit_AdvertisementCampaign_1($hashMap));
            }
        }
        }
        return JR.c('org::allbinary::business::advertisement::campaign::AdvertisementCampaigns').new.jinit_AdvertisementCampaigns_1($vector);
    }
    method get_2($storeName is copy, $name is copy) {
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $keysAndValues.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $storeName);
        $keysAndValues.put_2(JR.c('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData').getInstance_0().jf_NAME, $name);
        my $hashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($keysAndValues);
        if ((($hashMap).defined)) {
            return JR.c('org::allbinary::business::advertisement::campaign::AdvertisementCampaign').new.jinit_AdvertisementCampaign_1($hashMap);
        } else {
            return Any;
        }
    }
    method update_1($updatedValues is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().getInstance_0().jf_ID, $updatedValues.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().getInstance_0().jf_ID), $updatedValues);
    }
    method createTableStatement_0() {
        my $entryData = JR.c('org::allbinary::business::entry::EntryData').getInstance_0().getInstance_0();
        my $advertisementCampaignData = JR.c('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_START);
        $stringBuffer.append_1($entryData.jf_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($advertisementCampaignData.jf_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($advertisementCampaignData.jf_DESCRIPTION).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($advertisementCampaignData.jf_CONFIG).append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL).append_1(JR.c('org::allbinary::business::time::TimeData').getInstance_0().jf_START).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::time::TimeData').getInstance_0().jf_END).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($entryData.jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($entryData.jf_LASTMODIFIED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1($entryData.jf_ID).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        my $returnStr = self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
        return $returnStr;
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
    method insert_1($values is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
    }
}


JR.register('org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntity', org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntity);

