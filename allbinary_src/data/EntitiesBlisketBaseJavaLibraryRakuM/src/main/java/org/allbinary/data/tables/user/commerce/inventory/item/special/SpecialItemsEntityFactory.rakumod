# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.special
use v6.d;
need JR;
need java::lang::Object;
my $jci_SpecialItemsEntityFactory;
my $jsf_SpecialItemsEntityFactory__instance = Any;

class org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_SpecialItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_SpecialItemsEntityFactory;
        $jci_SpecialItemsEntityFactory = True;
        $jsf_SpecialItemsEntityFactory__instance = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityFactory').new.jinit_SpecialItemsEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_SpecialItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityFactory.jclinit; $jsf_SpecialItemsEntityFactory__instance }

    method initFields_SpecialItemsEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_SpecialItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityFactory.jclinit;
        return $jsf_SpecialItemsEntityFactory__instance;
    }
    method jinit_SpecialItemsEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_SpecialItemsEntityFactory();
        self;
    }
    method getSpecialItemsEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntity').new.jinit_SpecialItemsEntity_0();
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


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityFactory', org::allbinary::data::tables::user::commerce::inventory::item::special::SpecialItemsEntityFactory);

