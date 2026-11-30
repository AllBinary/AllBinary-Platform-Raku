# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.quoterequest
use v6.d;
need JR;
need java::lang::Object;
my $jci_QuoteRequestEntityFactory;
my $jsf_QuoteRequestEntityFactory__instance = Any;

class org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_QuoteRequestEntityFactory or org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_QuoteRequestEntityFactory;
        $jci_QuoteRequestEntityFactory = True;
        $jsf_QuoteRequestEntityFactory__instance = JR.c('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory').new.jinit_QuoteRequestEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_QuoteRequestEntityFactory or org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory.jclinit; $jsf_QuoteRequestEntityFactory__instance }

    method initFields_QuoteRequestEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_QuoteRequestEntityFactory or org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory.jclinit;
        return $jsf_QuoteRequestEntityFactory__instance;
    }
    method jinit_QuoteRequestEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_QuoteRequestEntityFactory();
        self;
    }
    method getQuoteRequestEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntity').new.jinit_QuoteRequestEntity_0();
            CATCH { default {
                my $jcaughtN71297 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71297, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71297;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71297);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory', org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory);

