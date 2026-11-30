# Generated Code Do Not Modify
# package org.allbinary.data.tables.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogTableEntityFactory;
my $jsf_LogTableEntityFactory__instance = Any;

class org::allbinary::data::tables::log::LogTableEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_LogTableEntityFactory or org::allbinary::data::tables::log::LogTableEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_LogTableEntityFactory;
        $jci_LogTableEntityFactory = True;
        $jsf_LogTableEntityFactory__instance = JR.c('org::allbinary::data::tables::log::LogTableEntityFactory').new.jinit_LogTableEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_LogTableEntityFactory or org::allbinary::data::tables::log::LogTableEntityFactory.jclinit; $jsf_LogTableEntityFactory__instance }

    method initFields_LogTableEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_LogTableEntityFactory or org::allbinary::data::tables::log::LogTableEntityFactory.jclinit;
        return $jsf_LogTableEntityFactory__instance;
    }
    method jinit_LogTableEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_LogTableEntityFactory();
        self;
    }
    method getLogTableEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::log::LogTableEntity').new.jinit_LogTableEntity_0();
            CATCH { default {
                my $jcaughtN71096 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71096, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71096;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71096);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::log::LogTableEntityFactory', org::allbinary::data::tables::log::LogTableEntityFactory);

