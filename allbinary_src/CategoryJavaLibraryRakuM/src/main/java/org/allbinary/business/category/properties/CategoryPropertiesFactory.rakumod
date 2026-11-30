# Generated Code Do Not Modify
# package org.allbinary.business.category.properties
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface;
my $jci_CategoryPropertiesFactory;

class org::allbinary::business::category::properties::CategoryPropertiesFactory is java::lang::Object does org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_categoryPropertiesInterface is rw = Any;

    submethod TWEAK() { $jci_CategoryPropertiesFactory or org::allbinary::business::category::properties::CategoryPropertiesFactory.jclinit; }

    method jclinit() {
        return if $jci_CategoryPropertiesFactory;
        $jci_CategoryPropertiesFactory = True;
    }

    method initFields_CategoryPropertiesFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_CategoryPropertiesFactory_1($name is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_CategoryPropertiesFactory();
        $!jf_categoryPropertiesInterface = JR.c('org::allbinary::business::category::properties::CategoryProperties').new.jinit_CategoryProperties_1($name);
        self;
    }
    multi method jinit_CategoryPropertiesFactory_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_CategoryPropertiesFactory();
        $!jf_categoryPropertiesInterface = JR.c('org::allbinary::business::category::properties::CategoryProperties').new.jinit_CategoryProperties_1($node);
        self;
    }
    multi method jinit_CategoryPropertiesFactory_1($categoryPropertiesHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_CategoryPropertiesFactory();
        $!jf_categoryPropertiesInterface = JR.c('org::allbinary::business::category::properties::CategoryProperties').new.jinit_CategoryProperties_1($categoryPropertiesHashMap);
        self;
    }
    method getInstance_0() {
        {
            return $!jf_categoryPropertiesInterface;
            CATCH { default {
                my $jcaughtN69595 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69595, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69595;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69595);
                }
            } }
        }
    }
}


JR.register('org::allbinary::business::category::properties::CategoryPropertiesFactory', org::allbinary::business::category::properties::CategoryPropertiesFactory);

