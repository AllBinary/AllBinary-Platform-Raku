# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.options
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicOptionItemsEntityFactory;
my $jsf_BasicOptionItemsEntityFactory__instance = Any;

class org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicOptionItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicOptionItemsEntityFactory;
        $jci_BasicOptionItemsEntityFactory = True;
        $jsf_BasicOptionItemsEntityFactory__instance = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory').new.jinit_BasicOptionItemsEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_BasicOptionItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory.jclinit; $jsf_BasicOptionItemsEntityFactory__instance }

    method initFields_BasicOptionItemsEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_BasicOptionItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory.jclinit;
        return $jsf_BasicOptionItemsEntityFactory__instance;
    }
    method jinit_BasicOptionItemsEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicOptionItemsEntityFactory();
        self;
    }
    method getBasicOptionItemsEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntity').new.jinit_BasicOptionItemsEntity_0();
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


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory', org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory);

