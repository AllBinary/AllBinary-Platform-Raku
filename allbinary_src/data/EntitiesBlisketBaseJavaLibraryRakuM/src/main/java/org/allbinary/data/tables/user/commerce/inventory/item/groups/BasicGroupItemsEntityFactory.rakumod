# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.groups
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicGroupItemsEntityFactory;
my $jsf_BasicGroupItemsEntityFactory__instance = Any;

class org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicGroupItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicGroupItemsEntityFactory;
        $jci_BasicGroupItemsEntityFactory = True;
        $jsf_BasicGroupItemsEntityFactory__instance = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory').new.jinit_BasicGroupItemsEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_BasicGroupItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory.jclinit; $jsf_BasicGroupItemsEntityFactory__instance }

    method initFields_BasicGroupItemsEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_BasicGroupItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory.jclinit;
        return $jsf_BasicGroupItemsEntityFactory__instance;
    }
    method jinit_BasicGroupItemsEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicGroupItemsEntityFactory();
        self;
    }
    method getBasicGroupItemsEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntity').new.jinit_BasicGroupItemsEntity_0();
            CATCH { default {
                my $jcaughtN71302 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71302, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71302;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71302);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory', org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory);

