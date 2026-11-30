# Generated Code Do Not Modify
# package org.allbinary.data.tables.workflow
use v6.d;
need JR;
need java::lang::Object;
my $jci_WorkFlowEntityFactory;
my $jsf_WorkFlowEntityFactory__instance = Any;

class org::allbinary::data::tables::workflow::WorkFlowEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_WorkFlowEntityFactory or org::allbinary::data::tables::workflow::WorkFlowEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowEntityFactory;
        $jci_WorkFlowEntityFactory = True;
        $jsf_WorkFlowEntityFactory__instance = JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').new.jinit_WorkFlowEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_WorkFlowEntityFactory or org::allbinary::data::tables::workflow::WorkFlowEntityFactory.jclinit; $jsf_WorkFlowEntityFactory__instance }

    method initFields_WorkFlowEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_WorkFlowEntityFactory or org::allbinary::data::tables::workflow::WorkFlowEntityFactory.jclinit;
        return $jsf_WorkFlowEntityFactory__instance;
    }
    method jinit_WorkFlowEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_WorkFlowEntityFactory();
        self;
    }
    method create2_0() {
        {
            return JR.c('org::allbinary::data::tables::workflow::WorkFlowEntity').new.jinit_WorkFlowEntity_0();
            CATCH { default {
                my $jcaughtN71164 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71164, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71164;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71164);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::workflow::WorkFlowEntityFactory', org::allbinary::data::tables::workflow::WorkFlowEntityFactory);

