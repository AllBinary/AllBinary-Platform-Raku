# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_InventoryEntityFactory;
my $jsf_InventoryEntityFactory__instance = Any;

class org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InventoryEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_InventoryEntityFactory;
        $jci_InventoryEntityFactory = True;
        $jsf_InventoryEntityFactory__instance = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').new.jinit_InventoryEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_InventoryEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory.jclinit; $jsf_InventoryEntityFactory__instance }

    method initFields_InventoryEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_InventoryEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory.jclinit;
        return $jsf_InventoryEntityFactory__instance;
    }
    method jinit_InventoryEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_InventoryEntityFactory();
        self;
    }
    method getInventoryEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity').new.jinit_InventoryEntity_0();
            CATCH { default {
                my $jcaughtN71727 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71727, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71727;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getInventoryEntityInstance()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71727);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory', org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory);

