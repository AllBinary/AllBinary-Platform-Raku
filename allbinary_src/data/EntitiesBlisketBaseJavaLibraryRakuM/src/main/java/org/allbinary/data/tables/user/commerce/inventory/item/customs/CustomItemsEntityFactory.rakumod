# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.customs
use v6.d;
need JR;
need java::lang::Object;
my $jci_CustomItemsEntityFactory;
my $jsf_CustomItemsEntityFactory__instance = Any;

class org::allbinary::data::tables::user::commerce::inventory::item::customs::CustomItemsEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CustomItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::customs::CustomItemsEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_CustomItemsEntityFactory;
        $jci_CustomItemsEntityFactory = True;
        $jsf_CustomItemsEntityFactory__instance = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::customs::CustomItemsEntityFactory').new.jinit_CustomItemsEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_CustomItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::customs::CustomItemsEntityFactory.jclinit; $jsf_CustomItemsEntityFactory__instance }

    method initFields_CustomItemsEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_CustomItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::customs::CustomItemsEntityFactory.jclinit;
        return $jsf_CustomItemsEntityFactory__instance;
    }
    method jinit_CustomItemsEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_CustomItemsEntityFactory();
        self;
    }
    method getCustomItemsEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::user::commerce::inventory::item::customs::CustomItemsEntity').new.jinit_CustomItemsEntity_0();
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


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::customs::CustomItemsEntityFactory', org::allbinary::data::tables::user::commerce::inventory::item::customs::CustomItemsEntityFactory);

