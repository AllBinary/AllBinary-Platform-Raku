# Generated Code Do Not Modify
# package org.allbinary.data.tables.workflow
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::workflow::WorkFlowEntityInterface;
my $jci_WorkFlowEntity;

class org::allbinary::data::tables::workflow::WorkFlowEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::workflow::WorkFlowEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_tableName is rw = Any;
    has $.jf_METHOD_GET is rw = Any;
    has $.jf_METHOD_UPDATE is rw = Any;

    submethod TWEAK() { $jci_WorkFlowEntity or org::allbinary::data::tables::workflow::WorkFlowEntity.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowEntity;
        $jci_WorkFlowEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_WorkFlowEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        $!jf_tableName = 'workflows';
        $!jf_METHOD_GET = 'get()';
        $!jf_METHOD_UPDATE = 'update';
        self;
    }
    method jinit_WorkFlowEntity_0() {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_WorkFlowEntity();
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
                my $jcaughtN73967 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73967, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73967;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN73967);
                }
            } }
        }
    }
    method delete_2($name is copy, $storeName is copy) {
        {
            my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $keysAndValues.put_2(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME, $name);
            $keysAndValues.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $storeName);
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_1($keysAndValues);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_commonStrings.jf_delete);
            }
            CATCH { default {
                my $jcaughtN74331 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74331, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74331;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_delete, $e);
            }
                } else {
                    JR.throw($jcaughtN74331);
                }
            } }
        }
    }
    method get_2($name is copy, $storeName is copy) {
        {
            my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $keysAndValues.put_2(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME, $name);
            $keysAndValues.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $storeName);
            my $hashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($keysAndValues);
            return JR.c('org::allbinary::logic::control::workflow::DbWorkFlowFactory').getInstance_0().getInstance_2($!jf_abeClientInformation, $hashMap);
            CATCH { default {
                my $jcaughtN74909 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74909, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN74909;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, $!jf_METHOD_GET, $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN74909, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74909;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, $!jf_METHOD_GET, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN74909);
                }
            } }
        }
    }
    method get_1($storeName is copy) {
        {
            my $workFlowsVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $keysAndValues.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $storeName);
            my $hashMapVector = self.org::allbinary::logic::communication::sql::AbSqlBean::getRows_1($keysAndValues);
            my $size = $hashMapVector.size_0();
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                my $workFlowHashMap = $hashMapVector.get_1($i);
                if ((($workFlowHashMap).defined)) {
                    $workFlowsVector.add_1(JR.c('org::allbinary::logic::control::workflow::DbWorkFlowFactory').getInstance_0().getInstance_2($!jf_abeClientInformation, $workFlowHashMap));
                }
            }
            }
            return $workFlowsVector;
            CATCH { default {
                my $jcaughtN75641 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75641, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75641;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, $!jf_METHOD_GET, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN75641);
                }
            } }
        }
    }
    method update_1($updatedValues is copy) {
        {
            my $wherekeysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $wherekeysAndValues.put_2(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME, $updatedValues.get_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME));
            $wherekeysAndValues.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $updatedValues.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME));
            self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_2($wherekeysAndValues, $updatedValues);
            CATCH { default {
                my $jcaughtN76347 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76347, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76347;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, $!jf_METHOD_UPDATE, $e);
            }
                } else {
                    JR.throw($jcaughtN76347);
                }
            } }
        }
    }
    method createTableStatement_0() {
        my $workFlowData = JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE).append_1($!jf_tableName).append_1(self.jf_sqlStrings.jf_START).append_1($workFlowData.jf_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME).append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL).append_1($workFlowData.jf_DATA).append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED).append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(self.jf_sqlStrings.jf_PRIMARY_KEY).append_1($workFlowData.jf_NAME).append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
}


JR.register('org::allbinary::data::tables::workflow::WorkFlowEntity', org::allbinary::data::tables::workflow::WorkFlowEntity);

