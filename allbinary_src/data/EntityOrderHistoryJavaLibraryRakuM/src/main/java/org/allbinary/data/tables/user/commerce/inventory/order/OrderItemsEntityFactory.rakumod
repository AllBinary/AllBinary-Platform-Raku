# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrderItemsEntityFactory;

class org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory is java::lang::Object {

    submethod TWEAK() { $jci_OrderItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_OrderItemsEntityFactory;
        $jci_OrderItemsEntityFactory = True;
    }

    method initFields_OrderItemsEntityFactory() {
        self;
    }
    method jinit_OrderItemsEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_OrderItemsEntityFactory();
        self;
    }
    method getInstance_0() {
        $jci_OrderItemsEntityFactory or org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntity').new.jinit_OrderItemsEntity_0();
            CATCH { default {
                my $jcaughtN71273 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71273, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71273;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'OrderItemsEntityFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71273);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory', org::allbinary::data::tables::user::commerce::inventory::order::OrderItemsEntityFactory);

