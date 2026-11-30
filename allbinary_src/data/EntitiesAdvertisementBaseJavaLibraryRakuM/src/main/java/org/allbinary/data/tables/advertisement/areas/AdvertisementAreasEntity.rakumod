# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.areas
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntityInterface;
my $jci_AdvertisementAreasEntity;

class org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_AdvertisementAreasEntity or org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntity.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementAreasEntity;
        $jci_AdvertisementAreasEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_AdvertisementAreasEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'advertisements';
        self;
    }
    method jinit_AdvertisementAreasEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_AdvertisementAreasEntity();
        self.setTableName_1($!jf_tableName);
        self;
    }
    method delete_1($value is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ID, $value);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_commonStrings.jf_delete);
            }
            CATCH { default {
                my $jcaughtN73340 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73340, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73340;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_delete, $e);
            }
                } else {
                    JR.throw($jcaughtN73340);
                }
            } }
        }
    }
    method get_1($storeName is copy) {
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
                $vector.add_1(JR.c('org::allbinary::business::advertisement::area::AdvertisementArea').new.jinit_AdvertisementArea_1($hashMap));
            }
        }
        }
        return $vector;
    }
    method get_2($storeName is copy, $advertisementAreaName is copy) {
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $keysAndValues.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $storeName);
        $keysAndValues.put_2(JR.c('org::allbinary::business::advertisement::area::AdvertisementAreaData').getInstance_0().jf_NAME, $advertisementAreaName);
        my $hashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($keysAndValues);
        if ((($hashMap).defined)) {
            return JR.c('org::allbinary::business::advertisement::area::AdvertisementArea').new.jinit_AdvertisementArea_1($hashMap);
        } else {
            return Any;
        }
    }
    method createTableStatement_0() {
        my $advertisementAreaData = JR.c('org::allbinary::business::advertisement::area::AdvertisementAreaData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_START);
        $stringBuffer.append_1($advertisementAreaData.jf_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($advertisementAreaData.jf_DESCRIPTION).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($advertisementAreaData.jf_CONSTRAINTS).append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL).append_1(JR.c('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData').getInstance_0().jf_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1($advertisementAreaData.jf_NAME).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        my $returnStr = self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
        return $returnStr;
    }
    method update_1($updatedValues is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3(JR.c('org::allbinary::business::advertisement::area::AdvertisementAreaData').getInstance_0().jf_NAME, $updatedValues.get_1(JR.c('org::allbinary::business::advertisement::area::AdvertisementAreaData').getInstance_0().jf_NAME), $updatedValues);
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
    method insert_1($values is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
    }
}


JR.register('org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntity', org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntity);

