# Generated Code Do Not Modify
# package org.allbinary.data.tables.log
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::log::LogTableEntityInterface;
my $jci_LogTableEntity;

class org::allbinary::data::tables::log::LogTableEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::log::LogTableEntityInterface {
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_LogTableEntity or org::allbinary::data::tables::log::LogTableEntity.jclinit; }

    method jclinit() {
        return if $jci_LogTableEntity;
        $jci_LogTableEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_LogTableEntity() {
        $!jf_tableName = 'log';
        self;
    }
    method jinit_LogTableEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::LogDbInitInfo').new.jinit_LogDbInitInfo_0());
        self.initFields_LogTableEntity();
        self.setTableName_1($!jf_tableName);
        self;
    }
    method createTableStatement_0() {
        my $abeHttpRequestInfoData = JR.c('org::allbinary::logic::communication::http::request::AbeHttpRequestInfoData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1($!jf_tableName).append_1(self.jf_sqlStrings.jf_START).append_1(self.jf_sqlStrings.jf_ID).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($abeHttpRequestInfoData.jf_HTTP_USER_AGENT).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($abeHttpRequestInfoData.jf_REMOTE_HOST).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN).append_1($abeHttpRequestInfoData.jf_REMOTE_ADDRESS).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($abeHttpRequestInfoData.jf_REQUEST_FILE_PATH).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($abeHttpRequestInfoData.jf_REMOTE_PORT).append_1(self.jf_sqlTypeStrings.jf_MAX_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1(self.jf_sqlStrings.jf_ID).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method deleteWhere_2($key is copy, $value is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2($key, $value);
    }
    method insert_1($values is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
}


JR.register('org::allbinary::data::tables::log::LogTableEntity', org::allbinary::data::tables::log::LogTableEntity);

