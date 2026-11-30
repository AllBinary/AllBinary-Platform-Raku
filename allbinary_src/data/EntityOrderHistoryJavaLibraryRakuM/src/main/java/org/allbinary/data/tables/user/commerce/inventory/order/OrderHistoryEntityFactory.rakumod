# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrderHistoryEntityFactory;

class org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory is java::lang::Object {

    submethod TWEAK() { $jci_OrderHistoryEntityFactory or org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryEntityFactory;
        $jci_OrderHistoryEntityFactory = True;
    }

    method initFields_OrderHistoryEntityFactory() {
        self;
    }
    method jinit_OrderHistoryEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrderHistoryEntityFactory();
        self;
    }
    method getInstance_0() {
        $jci_OrderHistoryEntityFactory or org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity').new.jinit_OrderHistoryEntity_0();
            CATCH { default {
                my $jcaughtN71852 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71852, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71852;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'OrderHistoryEntityFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71852);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory', org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory);

