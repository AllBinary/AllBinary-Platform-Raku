# Generated Code Do Not Modify
# package org.allbinary.data.tables.staticpages
use v6.d;
need JR;
need java::lang::Object;
my $jci_StaticPagesEntityFactory;
my $jsf_StaticPagesEntityFactory__instance = Any;

class org::allbinary::data::tables::staticpages::StaticPagesEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_StaticPagesEntityFactory or org::allbinary::data::tables::staticpages::StaticPagesEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_StaticPagesEntityFactory;
        $jci_StaticPagesEntityFactory = True;
        $jsf_StaticPagesEntityFactory__instance = JR.c('org::allbinary::data::tables::staticpages::StaticPagesEntityFactory').new.jinit_StaticPagesEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_StaticPagesEntityFactory or org::allbinary::data::tables::staticpages::StaticPagesEntityFactory.jclinit; $jsf_StaticPagesEntityFactory__instance }

    method initFields_StaticPagesEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_StaticPagesEntityFactory or org::allbinary::data::tables::staticpages::StaticPagesEntityFactory.jclinit;
        return $jsf_StaticPagesEntityFactory__instance;
    }
    method jinit_StaticPagesEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_StaticPagesEntityFactory();
        self;
    }
    method getStaticPagesEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::staticpages::StaticPagesEntity').new.jinit_StaticPagesEntity_0();
            CATCH { default {
                my $jcaughtN71294 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71294, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71294;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71294);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::staticpages::StaticPagesEntityFactory', org::allbinary::data::tables::staticpages::StaticPagesEntityFactory);

