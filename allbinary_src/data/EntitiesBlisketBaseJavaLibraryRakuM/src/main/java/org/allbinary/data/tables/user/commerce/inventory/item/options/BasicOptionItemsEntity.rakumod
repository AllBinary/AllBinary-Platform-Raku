# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.options
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityInterface;
my $jci_BasicOptionItemsEntity;

class org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_BasicOptionItemsEntity or org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntity.jclinit; }

    method jclinit() {
        return if $jci_BasicOptionItemsEntity;
        $jci_BasicOptionItemsEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_BasicOptionItemsEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        $!jf_tableName = 'basicoptionitems';
        self;
    }
    method jinit_BasicOptionItemsEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::InventoryDbInitInfo').new.jinit_InventoryDbInitInfo_0());
        self.initFields_BasicOptionItemsEntity();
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
                my $jcaughtN72235 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72235, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72235;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN72235);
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
                my $jcaughtN72592 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72592, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72592;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_delete, $e);
            }
                } else {
                    JR.throw($jcaughtN72592);
                }
            } }
        }
    }
    method createTableStatement_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1($!jf_tableName).append_1(self.jf_sqlStrings.jf_START).append_1($!jf_basicItemData.jf_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_TITLE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_DEFAULT_OPTION_ITEM).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_DEFAULT_OPTION_VALUE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_ONE_ITEM).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_ONE_VALUE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_TWO_ITEM).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_TWO_VALUE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_THREE_ITEM).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_THREE_VALUE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FOUR_ITEM).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FOUR_VALUE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FIVE_ITEM).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_FIVE_VALUE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SIX_ITEM).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SIX_VALUE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SEVEN_ITEM).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_SEVEN_VALUE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_EIGHT_ITEM).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_EIGHT_VALUE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_NINE_ITEM).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData').jsget_OPTION_ONE_NINE_VALUE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1($!jf_basicItemData.jf_ID).append_1(self.jf_sqlStrings.jf_END);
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
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntity', org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntity);

