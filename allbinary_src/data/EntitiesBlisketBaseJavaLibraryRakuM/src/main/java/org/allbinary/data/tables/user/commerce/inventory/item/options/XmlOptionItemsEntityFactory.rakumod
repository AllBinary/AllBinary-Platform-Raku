# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.item.options
use v6.d;
need JR;
need java::lang::Object;
my $jci_XmlOptionItemsEntityFactory;
my $jsf_XmlOptionItemsEntityFactory__instance = Any;

class org::allbinary::data::tables::user::commerce::inventory::item::options::XmlOptionItemsEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_XmlOptionItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::options::XmlOptionItemsEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_XmlOptionItemsEntityFactory;
        $jci_XmlOptionItemsEntityFactory = True;
        $jsf_XmlOptionItemsEntityFactory__instance = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::options::XmlOptionItemsEntityFactory').new.jinit_XmlOptionItemsEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_XmlOptionItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::options::XmlOptionItemsEntityFactory.jclinit; $jsf_XmlOptionItemsEntityFactory__instance }

    method initFields_XmlOptionItemsEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_XmlOptionItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::item::options::XmlOptionItemsEntityFactory.jclinit;
        return $jsf_XmlOptionItemsEntityFactory__instance;
    }
    method jinit_XmlOptionItemsEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_XmlOptionItemsEntityFactory();
        self;
    }
    method getXmlOptionItemsEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::user::commerce::inventory::item::options::XmlOptionItemsEntity').new.jinit_XmlOptionItemsEntity_0();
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


JR.register('org::allbinary::data::tables::user::commerce::inventory::item::options::XmlOptionItemsEntityFactory', org::allbinary::data::tables::user::commerce::inventory::item::options::XmlOptionItemsEntityFactory);

