# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.permissions
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityInterface;
my $jci_PermissionItemsEntity;

class org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_PermissionItemsEntity or org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntity.jclinit; }

    method jclinit() {
        return if $jci_PermissionItemsEntity;
        $jci_PermissionItemsEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_PermissionItemsEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        $!jf_tableName = 'permissionitems';
        self;
    }
    method jinit_PermissionItemsEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::InventoryDbInitInfo').new.jinit_InventoryDbInitInfo_0());
        self.initFields_PermissionItemsEntity();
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
                my $jcaughtN72160 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72160, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72160;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN72160);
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
                my $jcaughtN72517 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72517, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72517;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_delete, $e);
            }
                } else {
                    JR.throw($jcaughtN72517);
                }
            } }
        }
    }
    method createTableStatement_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1($!jf_tableName).append_1(self.jf_sqlStrings.jf_START).append_1($!jf_basicItemData.jf_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($!jf_basicItemData.jf_NUMBER).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_WHO).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_WHAT).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_TYPE).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_REMOTE_ADDR).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_START_TIME).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData').jsget_END_TIME).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($!jf_basicItemData.jf_PRICE).append_1(' DECIMAL (11,2) NOT NULL,').append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1($!jf_basicItemData.jf_ID).append_1(self.jf_sqlStrings.jf_END);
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


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntity', org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntity);

