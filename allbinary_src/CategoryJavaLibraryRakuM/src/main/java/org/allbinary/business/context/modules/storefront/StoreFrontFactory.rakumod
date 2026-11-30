# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontFactory;

class org::allbinary::business::context::modules::storefront::StoreFrontFactory is java::lang::Object {

    submethod TWEAK() { $jci_StoreFrontFactory or org::allbinary::business::context::modules::storefront::StoreFrontFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontFactory;
        $jci_StoreFrontFactory = True;
    }

    method initFields_StoreFrontFactory() {
        self;
    }
    method jinit_StoreFrontFactory_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontFactory();
        self;
    }
    method getInstance_1($storeName is copy) {
        $jci_StoreFrontFactory or org::allbinary::business::context::modules::storefront::StoreFrontFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            my $storeFronts = JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0();
            return $storeFronts.getStoreFrontInterface_1($storeName);
            CATCH { default {
                my $jcaughtN72615 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72615, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72615;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'StoreFrontFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72615);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::context::modules::storefront::StoreFrontFactory', org::allbinary::business::context::modules::storefront::StoreFrontFactory);

