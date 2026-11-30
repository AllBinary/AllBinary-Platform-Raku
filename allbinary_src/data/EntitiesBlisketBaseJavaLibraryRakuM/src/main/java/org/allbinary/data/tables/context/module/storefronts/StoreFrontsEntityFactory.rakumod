# Generated Code Do Not Modify
# package org.allbinary.data.tables.context.module.storefronts
use v6.d;
need JR;
need java::lang::Object;
my $jci_StoreFrontsEntityFactory;
my $jsf_StoreFrontsEntityFactory__instance = Any;

class org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_StoreFrontsEntityFactory or org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontsEntityFactory;
        $jci_StoreFrontsEntityFactory = True;
        $jsf_StoreFrontsEntityFactory__instance = JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').new.jinit_StoreFrontsEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_StoreFrontsEntityFactory or org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory.jclinit; $jsf_StoreFrontsEntityFactory__instance }

    method initFields_StoreFrontsEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_StoreFrontsEntityFactory or org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory.jclinit;
        return $jsf_StoreFrontsEntityFactory__instance;
    }
    method jinit_StoreFrontsEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_StoreFrontsEntityFactory();
        self;
    }
    method getStoreFrontsEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntity').new.jinit_StoreFrontsEntity_0();
            CATCH { default {
                my $jcaughtN72245 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72245, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72245;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN72245);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory', org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory);

