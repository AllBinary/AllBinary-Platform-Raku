# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefronts
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::init::InitSql;
my $jci_BasicStoreFrontsEntity;

class org::allbinary::business::context::modules::storefronts::BasicStoreFrontsEntity is org::allbinary::business::init::InitSql {
    has $.jf_logUtil is rw = Any;
    has $.jf_tableName is rw = Any;

    submethod TWEAK() { $jci_BasicStoreFrontsEntity or org::allbinary::business::context::modules::storefronts::BasicStoreFrontsEntity.jclinit; }

    method jclinit() {
        return if $jci_BasicStoreFrontsEntity;
        $jci_BasicStoreFrontsEntity = True;
        org::allbinary::business::init::InitSql.jclinit;
    }

    method initFields_BasicStoreFrontsEntity() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_tableName = 'storefronts';
        self;
    }
    method jinit_BasicStoreFrontsEntity_0() {
        self.jinit_InitSql_1(JR.c('org::allbinary::business::init::db::UserDbInitInfo').new.jinit_UserDbInitInfo_0());
        self.initFields_BasicStoreFrontsEntity();
        self.setTable_1($!jf_tableName);
        self;
    }
    method getStoreFrontInterface_1($name is copy) {
        my $keysAndValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $keysAndValues.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $name);
        my $storeHashMap = self.org::allbinary::business::init::InitSql::getRow_1($keysAndValues);
        if ((!($storeHashMap).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('No Such Store: ') ~ JR.s($name))));
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
            $!jf_logUtil.putF_3((JR.s('StoreFront: ') ~ JR.s($storeHashMap.toString_0())), self, 'getStore()');
        }
        return JR.c('org::allbinary::business::context::modules::storefronts::BasicStoreFront').new.jinit_BasicStoreFront_1($storeHashMap);
    }
}


JR.register('org::allbinary::business::context::modules::storefronts::BasicStoreFrontsEntity', org::allbinary::business::context::modules::storefronts::BasicStoreFrontsEntity);

