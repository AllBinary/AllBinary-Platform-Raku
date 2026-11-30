# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.sales
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntityInterface;
my $jci_AffiliateSalesEntity;

class org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_AffiliateSalesEntity or org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntity.jclinit; }

    method jclinit() {
        return if $jci_AffiliateSalesEntity;
        $jci_AffiliateSalesEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_AffiliateSalesEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'affiliate';
        self;
    }
    method jinit_AffiliateSalesEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_AffiliateSalesEntity();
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
                my $jcaughtN72067 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72067, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72067;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_delete, $e);
            }
                } else {
                    JR.throw($jcaughtN72067);
                }
            } }
        }
    }
    method createTableStatement_0() {
        my $entryData = JR.c('org::allbinary::business::entry::EntryData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE);
        $stringBuffer.append_1(self.getTableName_0());
        $stringBuffer.append_1(self.jf_sqlStrings.jf_START);
        $stringBuffer.append_1($entryData.jf_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::user::group::GroupData').jsget_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($entryData.jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1($entryData.jf_LASTMODIFIED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1($entryData.jf_ID).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        my $returnStr = self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
        return $returnStr;
    }
    method update_1($updatedValues is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ID, $updatedValues.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ID), $updatedValues);
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
    method insert_1($values is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
    }
}


JR.register('org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntity', org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntity);

