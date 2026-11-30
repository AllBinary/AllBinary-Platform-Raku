# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.billing
use v6.d;
need JR;
need java::lang::Object;
my $jci_BillingAddressesEntityFactory;
my $jsf_BillingAddressesEntityFactory__instance = Any;

class org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BillingAddressesEntityFactory or org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_BillingAddressesEntityFactory;
        $jci_BillingAddressesEntityFactory = True;
        $jsf_BillingAddressesEntityFactory__instance = JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory').new.jinit_BillingAddressesEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_BillingAddressesEntityFactory or org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory.jclinit; $jsf_BillingAddressesEntityFactory__instance }

    method initFields_BillingAddressesEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_BillingAddressesEntityFactory or org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory.jclinit;
        return $jsf_BillingAddressesEntityFactory__instance;
    }
    method jinit_BillingAddressesEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_BillingAddressesEntityFactory();
        self;
    }
    method getInstance_1($userName is copy) {
        {
            return JR.c('org::allbinary::data::tables::user::address::billing::BillingAddressesEntity').new.jinit_BillingAddressesEntity_1($userName);
            CATCH { default {
                my $jcaughtN71457 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71457, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71457;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71457);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory', org::allbinary::data::tables::user::address::billing::BillingAddressesEntityFactory);

