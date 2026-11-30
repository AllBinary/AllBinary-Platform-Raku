# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontViewFactory;

class org::allbinary::business::context::modules::storefront::StoreFrontViewFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_StoreFrontViewFactory or org::allbinary::business::context::modules::storefront::StoreFrontViewFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontViewFactory;
        $jci_StoreFrontViewFactory = True;
    }

    method initFields_StoreFrontViewFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreFrontViewFactory_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontViewFactory();
        self;
    }
    method getInstance_1($storeName is copy) {
        $jci_StoreFrontViewFactory or org::allbinary::business::context::modules::storefront::StoreFrontViewFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            my $storeFronts = JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0();
            return JR.c('org::allbinary::business::context::modules::storefront::StoreFrontView').new.jinit_StoreFrontView_1($storeFronts.getStoreFrontInterface_1($storeName));
            CATCH { default {
                my $jcaughtN72528 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72528, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72528;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'StoreFrontFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72528);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::context::modules::storefront::StoreFrontViewFactory', org::allbinary::business::context::modules::storefront::StoreFrontViewFactory);

