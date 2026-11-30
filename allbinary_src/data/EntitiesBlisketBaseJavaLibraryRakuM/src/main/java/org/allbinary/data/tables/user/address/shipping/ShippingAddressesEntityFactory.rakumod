# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.shipping
use v6.d;
need JR;
need java::lang::Object;
my $jci_ShippingAddressesEntityFactory;
my $jsf_ShippingAddressesEntityFactory__instance = Any;

class org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ShippingAddressesEntityFactory or org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_ShippingAddressesEntityFactory;
        $jci_ShippingAddressesEntityFactory = True;
        $jsf_ShippingAddressesEntityFactory__instance = JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory').new.jinit_ShippingAddressesEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_ShippingAddressesEntityFactory or org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory.jclinit; $jsf_ShippingAddressesEntityFactory__instance }

    method initFields_ShippingAddressesEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_ShippingAddressesEntityFactory or org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory.jclinit;
        return $jsf_ShippingAddressesEntityFactory__instance;
    }
    method jinit_ShippingAddressesEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_ShippingAddressesEntityFactory();
        self;
    }
    method getInstance_1($userName is copy) {
        {
            return JR.c('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity').new.jinit_ShippingAddressesEntity_1($userName);
            CATCH { default {
                my $jcaughtN71457 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71457, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71457;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getShippingAddressesEntityInstance()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71457);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory', org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntityFactory);

