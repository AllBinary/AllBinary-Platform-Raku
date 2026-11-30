# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityInterface;
my $jci_DownloadItemsEntity;

class org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_DownloadItemsEntity or org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntity.jclinit; }

    method jclinit() {
        return if $jci_DownloadItemsEntity;
        $jci_DownloadItemsEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_DownloadItemsEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        $!jf_tableName = 'downloaditems';
        self;
    }
    method jinit_DownloadItemsEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::InventoryDbInitInfo').new.jinit_InventoryDbInitInfo_0());
        self.initFields_DownloadItemsEntity();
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
                my $jcaughtN73487 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73487, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73487;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN73487);
                }
            } }
        }
    }
    method delete_1($value is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_ID, $value);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_commonStrings.jf_delete);
            }
            CATCH { default {
                my $jcaughtN73844 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73844, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73844;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_delete, $e);
            }
                } else {
                    JR.throw($jcaughtN73844);
                }
            } }
        }
    }
    method update_1($updatedValues is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_ID, $updatedValues.get_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_ID), $updatedValues);
    }
    method getForItem_1($id is copy) {
        my $returnVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $keysAndValues.put_2($!jf_basicItemData.jf_ID, $id);
        my $vector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($keysAndValues);
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $hashMap = $vector.get_1($index);
            $returnVector.add_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem').new.jinit_DownloadableItem_1($hashMap));
        }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('Found: ') ~ JR.str($size)), self, 'getForItem');
        }
        return $returnVector;
    }
    method getForItem_2($id is copy, $downloadItemId is copy) {
        my $returnVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $keysAndValues.put_2($!jf_basicItemData.jf_ID, $id);
        $keysAndValues.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_ID, $downloadItemId);
        my $vector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($keysAndValues);
        my $size = $vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $hashMap = $vector.get_1($index);
            $returnVector.add_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem').new.jinit_DownloadableItem_1($hashMap));
        }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
            $!jf_logUtil.putF_3((JR.s('Found: ') ~ JR.str($size)), self, 'getForItem');
        }
        return $returnVector;
    }
    method createTableStatement_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1($!jf_tableName).append_1(self.jf_sqlStrings.jf_START).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($!jf_basicItemData.jf_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_SPECIAL_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VERSION).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_CHANGES).append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_SYSTEM).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_PLATFORM).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_LICENSE_FILE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_FILE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_SIZE).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_RETRIES).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_ID).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntity', org::allbinary::data::tables::user::commerce::inventory::item::downloads::DownloadItemsEntity);

