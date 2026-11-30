# Generated Code Do Not Modify
# package org.allbinary.data.tables.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::sql::AbSqlBean;
need org::allbinary::data::tables::transform::info::TransformInfoEntityInterface;
my $jci_TransformInfoEntity;

class org::allbinary::data::tables::transform::info::TransformInfoEntity is org::allbinary::logic::communication::sql::AbSqlBean does org::allbinary::data::tables::transform::info::TransformInfoEntityInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_transformInfoFactoryInterface is rw = Any;
    has $.jf_transformInfoObjectConfigAndManipulatorFactoryInterface is rw = Any;
    has $.jf_transformInfoObjectConfigGeneratorFactoryInterface is rw = Any;

    submethod TWEAK() { $jci_TransformInfoEntity or org::allbinary::data::tables::transform::info::TransformInfoEntity.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoEntity;
        $jci_TransformInfoEntity = True;
        org::allbinary::logic::communication::sql::AbSqlBean.jclinit;
    }

    method initFields_TransformInfoEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'transforminfo';
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_TransformInfoEntity_3($transformInfoObjectConfigGeneratorFactoryInterface is copy, $transformInfoObjectConfigAndManipulatorFactoryInterface is copy, $transformInfoFactoryInterface is copy) {
        self.jinit_AbSqlBean_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_TransformInfoEntity();
        self.setTableName_1($!jf_tableName);
        $!jf_transformInfoObjectConfigGeneratorFactoryInterface = $transformInfoObjectConfigGeneratorFactoryInterface;
        $!jf_transformInfoObjectConfigAndManipulatorFactoryInterface = $transformInfoObjectConfigAndManipulatorFactoryInterface;
        $!jf_transformInfoFactoryInterface = $transformInfoFactoryInterface;
        self;
    }
    method insert_1($values is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::insert_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_INSERT);
            }
            CATCH { default {
                my $jcaughtN75015 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75015, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75015;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_INSERT, $e);
            }
                } else {
                    JR.throw($jcaughtN75015);
                }
            } }
        }
    }
    method delete_1($value is copy) {
        {
            self.org::allbinary::logic::communication::sql::AbSqlBean::deleteWhere_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME, $value);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_SUCCESS, self, self.jf_commonStrings.jf_delete);
            }
            CATCH { default {
                my $jcaughtN75372 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75372, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75372;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, self.jf_commonStrings.jf_delete, $e);
            }
                } else {
                    JR.throw($jcaughtN75372);
                }
            } }
        }
    }
    method get_3($name is copy, $propertiesHashMap is copy, $pageContext is copy) {
        my $transformInfoData = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0();
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $keysAndValues.put_2($transformInfoData.jf_NAME, $name);
        my $hashMap = self.org::allbinary::logic::communication::sql::AbSqlBean::getRow_1($keysAndValues);
        if ((($hashMap).defined)) {
            my $anyType = $hashMap.get_1($transformInfoData.jf_OBJECTCONFIG);
            if ((($anyType).defined)) {
                my $string = $anyType;
                $hashMap.put_2($transformInfoData.jf_OBJECTCONFIG, JR.newString(JR.c('org::allbinary::logic::control::crypt::Encoder').decode_1($string)));
            }
            my $objectData = $hashMap.get_1($transformInfoData.jf_DATA);
            if ((($objectData).defined)) {
                my $string = $objectData;
                $hashMap.put_2($transformInfoData.jf_DATA, JR.newString(JR.c('org::allbinary::logic::control::crypt::Encoder').decode_1($string)));
            }
            return $!jf_transformInfoFactoryInterface.getInstance_3($hashMap, $propertiesHashMap, $pageContext);
        } else {
            return Any;
        }
    }
    method getObjectConfigs_1($storeName is copy) {
        my $objectConfigVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $objectConfigColumnVector = self.getColumnWhere_3(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_OBJECTCONFIG, JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $storeName);
        my $size = $objectConfigColumnVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $objectConfigString = $objectConfigColumnVector.get_1($i);
            $objectConfigString = JR.newString(JR.c('org::allbinary::logic::control::crypt::Encoder').decode_1($objectConfigString));
            $objectConfigVector.add_1($!jf_transformInfoObjectConfigAndManipulatorFactoryInterface.getInstance_3($!jf_abeClientInformation, self, JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($objectConfigString)));
        }
        }
        return $objectConfigVector;
    }
    method getNames_1($storeName is copy) {
        my $viewNameVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $columnVector = self.getColumnWhere_3(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME, JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $storeName);
        my $size = $columnVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $viewNameString = $columnVector.get_1($i);
            $viewNameVector.add_1($viewNameString);
        }
        }
        return $viewNameVector;
    }
    method createTableStatement_0() {
        my $transformInfoData = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.jf_sqlStrings.jf_CREATE_TABLE);
        $stringBuffer.append_1($!jf_tableName);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_START);
        $stringBuffer.append_1($transformInfoData.jf_NAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($transformInfoData.jf_OBJECTFILENAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($transformInfoData.jf_OBJECT);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1($transformInfoData.jf_OBJECTCONFIGFILENAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($transformInfoData.jf_OBJECTCONFIG);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1($transformInfoData.jf_TEMPLATEFILENAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($transformInfoData.jf_TEMPLATE);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1($transformInfoData.jf_DATAFILENAME);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_CHAR_COLUMN_NOT_NULL);
        $stringBuffer.append_1($transformInfoData.jf_DATA);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_BLOB_NOT_NULL);
        $stringBuffer.append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED);
        $stringBuffer.append_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED);
        $stringBuffer.append_1(self.jf_sqlTypeStrings.jf_MAX_BIG_INT_UNSIGNED_NOT_NULL);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_PRIMARY_KEY);
        $stringBuffer.append_1($transformInfoData.jf_NAME);
        $stringBuffer.append_1(self.jf_sqlStrings.jf_END);
        return $stringBuffer.toString_0();
    }
    method createTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::createTable_1(self.createTableStatement_0());
    }
    method update_1($updatedValues is copy) {
        self.org::allbinary::logic::communication::sql::AbSqlBean::updateWhere_3(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME, $updatedValues.get_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME), $updatedValues);
    }
    method dropTable_0() {
        return self.org::allbinary::logic::communication::sql::AbSqlBean::dropTable_0();
    }
}


JR.register('org::allbinary::data::tables::transform::info::TransformInfoEntity', org::allbinary::data::tables::transform::info::TransformInfoEntity);

