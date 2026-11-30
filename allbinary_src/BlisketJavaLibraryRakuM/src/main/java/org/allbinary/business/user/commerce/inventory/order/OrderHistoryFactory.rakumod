# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrderHistoryFactory;

class org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_OrderHistoryFactory or org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryFactory;
        $jci_OrderHistoryFactory = True;
    }

    method initFields_OrderHistoryFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderHistoryFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrderHistoryFactory();
        self;
    }
    method getInstance_1($id is copy) {
        $jci_OrderHistoryFactory or org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            my $orderHistoryEntityInterface = JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity').new.jinit_OrderHistoryEntity_0();
            return $orderHistoryEntityInterface.getOrder_1($id);
            CATCH { default {
                my $jcaughtN72999 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72999, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72999;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'OrderHistoryFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72999);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory', org::allbinary::business::user::commerce::inventory::order::OrderHistoryFactory);

