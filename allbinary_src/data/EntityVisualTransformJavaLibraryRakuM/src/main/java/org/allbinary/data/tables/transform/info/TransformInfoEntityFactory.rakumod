# Generated Code Do Not Modify
# package org.allbinary.data.tables.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoEntityFactory;

class org::allbinary::data::tables::transform::info::TransformInfoEntityFactory is java::lang::Object {

    submethod TWEAK() { $jci_TransformInfoEntityFactory or org::allbinary::data::tables::transform::info::TransformInfoEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoEntityFactory;
        $jci_TransformInfoEntityFactory = True;
    }

    method initFields_TransformInfoEntityFactory() {
        self;
    }
    method jinit_TransformInfoEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoEntityFactory();
        self;
    }
    method getInstance_3($transformInfoObjectConfigGeneratorFactoryInterface is copy, $transformInfoObjectConfigAndManipulatorFactoryInterface is copy, $transformInfoFactoryInterface is copy) {
        $jci_TransformInfoEntityFactory or org::allbinary::data::tables::transform::info::TransformInfoEntityFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntity').new.jinit_TransformInfoEntity_3($transformInfoObjectConfigGeneratorFactoryInterface, $transformInfoObjectConfigAndManipulatorFactoryInterface, $transformInfoFactoryInterface);
            CATCH { default {
                my $jcaughtN71579 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71579, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71579;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'TransformInfoEntityFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71579);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::transform::info::TransformInfoEntityFactory', org::allbinary::data::tables::transform::info::TransformInfoEntityFactory);

