# Generated Code Do Not Modify
# package org.allbinary.data.tables.generator
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::generator::IdGeneratorEntityInterface;
my $jci_IdGeneratorEntity;

class org::allbinary::data::tables::generator::IdGeneratorEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::generator::IdGeneratorEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;
    has $.jf_tableData is rw = Any;
    has $.jf_NAME is rw = Any;
    has $.jf_VALUE is rw = Any;

    submethod TWEAK() { $jci_IdGeneratorEntity or org::allbinary::data::tables::generator::IdGeneratorEntity.jclinit; }

    method jclinit() {
        return if $jci_IdGeneratorEntity;
        $jci_IdGeneratorEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_IdGeneratorEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'idgenerator';
        $!jf_NAME = 'NAME';
        $!jf_VALUE = 'VALUE';
        self;
    }
    method jinit_IdGeneratorEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_IdGeneratorEntity();
        $!jf_tableData = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1($!jf_tableName).append_1(self.jf_sqlStrings.jf_START).append_1($!jf_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($!jf_VALUE).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1($!jf_NAME).append_1(self.jf_sqlStrings.jf_END).toString_0();
        self.org::allbinary::logic::communication::sql::AbSqlBean::setTableName_1($!jf_tableName);
        self;
    }
    method get_1($name is copy) {
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $keysAndValues.put_2($!jf_NAME, $name);
        my $hashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($keysAndValues);
        if ((($hashMap.get_1($!jf_NAME)).compareTo_1($name) != 0)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('results do not match'));
        }
        my $value = $hashMap.get_1($!jf_VALUE);
        return JR.c('java::lang::Long').parseLong_1($value);
    }
    method insert_1($values is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_INSERT);
            CATCH { default {
                my $jcaughtN72817 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72817, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72817;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
                } else {
                    JR.throw($jcaughtN72817);
                }
            } }
        }
    }
    method delete_1($value is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2($!jf_NAME, $value);
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_commonStrings.jf_delete);
            CATCH { default {
                my $jcaughtN73054 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73054, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73054;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_delete, $e);
                } else {
                    JR.throw($jcaughtN73054);
                }
            } }
        }
    }
    method update_2($name is copy, $value is copy) {
        my $map = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $map.put_2($!jf_NAME, $name);
        $map.put_2($!jf_VALUE, $value.toString_0());
        self.update_1($map);
    }
    method update_1($hashMap is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3($!jf_NAME, $hashMap.get_1($!jf_NAME), $hashMap);
    }
    method createTable_0() {
        my $returnStr = self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1($!jf_tableData);
        return $returnStr;
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
    method deleteWhere_2($key is copy, $value is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2($key, $value);
    }
}


JR.register('org::allbinary::data::tables::generator::IdGeneratorEntity', org::allbinary::data::tables::generator::IdGeneratorEntity);

