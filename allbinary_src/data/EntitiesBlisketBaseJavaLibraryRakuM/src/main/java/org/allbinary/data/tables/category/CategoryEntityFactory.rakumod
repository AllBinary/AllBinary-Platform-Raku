# Generated Code Do Not Modify
# package org.allbinary.data.tables.category
use v6.d;
need JR;
need java::lang::Object;
my $jci_CategoryEntityFactory;
my $jsf_CategoryEntityFactory__instance = Any;

class org::allbinary::data::tables::category::CategoryEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_CategoryEntityFactory or org::allbinary::data::tables::category::CategoryEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_CategoryEntityFactory;
        $jci_CategoryEntityFactory = True;
        $jsf_CategoryEntityFactory__instance = JR.c('org::allbinary::data::tables::category::CategoryEntityFactory').new.jinit_CategoryEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_CategoryEntityFactory or org::allbinary::data::tables::category::CategoryEntityFactory.jclinit; $jsf_CategoryEntityFactory__instance }

    method initFields_CategoryEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_CategoryEntityFactory or org::allbinary::data::tables::category::CategoryEntityFactory.jclinit;
        return $jsf_CategoryEntityFactory__instance;
    }
    method jinit_CategoryEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_CategoryEntityFactory();
        self;
    }
    method getCategoryEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::category::CategoryEntity').new.jinit_CategoryEntity_0();
            CATCH { default {
                my $jcaughtN71122 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71122, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71122;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'getCategoryEntityInstance()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71122);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::category::CategoryEntityFactory', org::allbinary::data::tables::category::CategoryEntityFactory);

