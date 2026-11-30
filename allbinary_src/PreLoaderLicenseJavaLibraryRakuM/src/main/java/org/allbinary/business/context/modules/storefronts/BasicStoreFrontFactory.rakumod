# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefronts
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicStoreFrontFactory;
my $jsf_BasicStoreFrontFactory__instance = Any;

class org::allbinary::business::context::modules::storefronts::BasicStoreFrontFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicStoreFrontFactory or org::allbinary::business::context::modules::storefronts::BasicStoreFrontFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicStoreFrontFactory;
        $jci_BasicStoreFrontFactory = True;
        $jsf_BasicStoreFrontFactory__instance = JR.c('org::allbinary::business::context::modules::storefronts::BasicStoreFrontFactory').new.jinit_BasicStoreFrontFactory_0();
    }
    method jsget_instance() is rw { $jci_BasicStoreFrontFactory or org::allbinary::business::context::modules::storefronts::BasicStoreFrontFactory.jclinit; $jsf_BasicStoreFrontFactory__instance }

    method initFields_BasicStoreFrontFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_BasicStoreFrontFactory or org::allbinary::business::context::modules::storefronts::BasicStoreFrontFactory.jclinit;
        return $jsf_BasicStoreFrontFactory__instance;
    }
    method jinit_BasicStoreFrontFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicStoreFrontFactory();
        self;
    }
    method getInstance_1($storeName is copy) {
        {
            my $storeFronts = JR.c('org::allbinary::business::context::modules::storefronts::BasicStoreFrontsEntity').new.jinit_BasicStoreFrontsEntity_0();
            return $storeFronts.getStoreFrontInterface_1($storeName);
            CATCH { default {
                my $jcaughtN70839 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70839, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70839;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70839);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::context::modules::storefronts::BasicStoreFrontFactory', org::allbinary::business::context::modules::storefronts::BasicStoreFrontFactory);

