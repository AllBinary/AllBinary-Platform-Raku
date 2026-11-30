# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityInterface;
my $jci_InventoryEntity;

class org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_InventoryEntity or org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity.jclinit; }

    method jclinit() {
        return if $jci_InventoryEntity;
        $jci_InventoryEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_InventoryEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        $!jf_tableName = 'basicinventory';
        self;
    }
    method jinit_InventoryEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::InventoryDbInitInfo').new.jinit_InventoryDbInitInfo_0());
        self.initFields_InventoryEntity();
        self.setTableName_1($!jf_tableName);
        self;
    }
    method insert_1($values is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_INSERT);
            }
            CATCH { default {
                my $jcaughtN74952 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74952, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74952;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN74952);
                }
            } }
        }
    }
    method delete_1($value is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2($!jf_basicItemData.jf_ID, $value);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_commonStrings.jf_delete);
            }
            CATCH { default {
                my $jcaughtN75309 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75309, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75309;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_delete, $e);
            }
                } else {
                    JR.throw($jcaughtN75309);
                }
            } }
        }
    }
    method getItems_1($storeFrontInterface is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('Getting Items For: ') ~ JR.s($storeFrontInterface.getName_0())), self, 'getItems');
        }
        my $itemVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $itemHashMapVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($keysAndValues);
        my $size = $itemHashMapVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $itemHashMap = $itemHashMapVector.get_1($i);
            if ((($itemHashMap).defined)) {
                my $category = $itemHashMap.get_1($!jf_basicItemData.jf_CATEGORY);
                if (((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($category)) && $category.startsWith_1($storeFrontInterface.getCategoryPath_0()))) {
                    $itemVector.add_1(JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItem').new.jinit_BasicItem_1($itemHashMap));
                }
            }
        }
        }
        return $itemVector;
    }
    method getItem_1($id is copy) {
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $keysAndValues.put_2($!jf_basicItemData.jf_ID, $id);
        my $itemHashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($keysAndValues);
        if ((($itemHashMap).defined)) {
            return JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItem').new.jinit_BasicItem_1($itemHashMap);
        } else {
            return Any;
        }
    }
    method getWeight_1($id is copy) {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::getField_3($!jf_basicItemData.jf_ID, $id, $!jf_basicItemData.jf_WEIGHT);
    }
    method createTableStatement_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE);
        $stringBuffer.append_1($!jf_tableName);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_START);
        $stringBuffer.append_1($!jf_basicItemData.jf_ID);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_NUMBER);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_INBASKETS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_WEIGHT);
        $stringBuffer.append_1(' VARCHAR(20) NOT NULL,');
        $stringBuffer.append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_NEWORUSED);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_SUMMARY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_DISTRIBUTOR);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_IDUSEDBYDISTRIBUTOR);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_PRODUCEDBY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_PRODUCTIONDATE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_STARTPRODUCTIONDATE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_DESCRIPTION);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_KEYWORDS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_CATEGORY);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_TYPE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_SMALLIMAGE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_MEDIUMIMAGE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_LARGEIMAGE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_PRICE);
        $stringBuffer.append_1(' VARCHAR(20) NOT NULL,');
        $stringBuffer.append_1($!jf_basicItemData.jf_COMMENT);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_CUSTOMS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_DOWNLOADS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_GROUPS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_OPTIONS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_PERMISSIONS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1($!jf_basicItemData.jf_SPECIALS);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_PRIMARY_KEY);
        $stringBuffer.append_1($!jf_basicItemData.jf_ID);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method update_1($updatedValues is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3($!jf_basicItemData.jf_ID, $updatedValues.get_1($!jf_basicItemData.jf_ID), $updatedValues);
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
    method deleteWhere_2($key is copy, $value is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2($key, $value);
    }
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity', org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity);

