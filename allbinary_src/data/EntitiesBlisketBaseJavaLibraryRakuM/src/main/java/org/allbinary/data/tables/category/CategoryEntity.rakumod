# Generated Code Do Not Modify
# package org.allbinary.data.tables.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::category::CategoryEntityInterface;
my $jci_CategoryEntity;

class org::allbinary::data::tables::category::CategoryEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::category::CategoryEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_CategoryEntity or org::allbinary::data::tables::category::CategoryEntity.jclinit; }

    method jclinit() {
        return if $jci_CategoryEntity;
        $jci_CategoryEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_CategoryEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'categories';
        self;
    }
    method jinit_CategoryEntity_1($categoryFactoryInterface is copy) {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::InventoryDbInitInfo').new.jinit_InventoryDbInitInfo_0());
        self.initFields_CategoryEntity();
        self.setTableName_1($!jf_tableName);
        self;
    }
    method jinit_CategoryEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::InventoryDbInitInfo').new.jinit_InventoryDbInitInfo_0());
        self.initFields_CategoryEntity();
        self.setTableName_1($!jf_tableName);
        self;
    }
    multi method insert_1($category is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::category::Category')) }) {
        {
            my $categoryVector = $category.toVector_0();
            my $values = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $values.add_1($categoryVector.get_1(0));
            $values.add_1($categoryVector.get_1(1));
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_INSERT);
            }
            CATCH { default {
                my $jcaughtN73981 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73981, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73981;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN73981);
                }
            } }
        }
    }
    method delete_1($value is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME, $value);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_commonStrings.jf_delete);
            }
            CATCH { default {
                my $jcaughtN74516 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74516, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74516;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_delete, $e);
            }
                } else {
                    JR.throw($jcaughtN74516);
                }
            } }
        }
    }
    method createTableStatement_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE);
        $stringBuffer.append_1($!jf_tableName);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_START);
        $stringBuffer.append_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_LEVEL);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_PRIMARY_KEY);
        $stringBuffer.append_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method update_1($updatedValues is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME, $updatedValues.get_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_NAME), $updatedValues);
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
    multi method insert_1($values is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
    }
}


JR.register('org::allbinary::data::tables::category::CategoryEntity', org::allbinary::data::tables::category::CategoryEntity);

