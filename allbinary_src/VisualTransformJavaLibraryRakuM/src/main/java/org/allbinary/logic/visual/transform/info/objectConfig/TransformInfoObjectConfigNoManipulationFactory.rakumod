# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoObjectConfigNoManipulationFactory;
my $jsf_TransformInfoObjectConfigNoManipulationFactory__instance = Any;

class org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigNoManipulationFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformInfoObjectConfigNoManipulationFactory or org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigNoManipulationFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoObjectConfigNoManipulationFactory;
        $jci_TransformInfoObjectConfigNoManipulationFactory = True;
        $jsf_TransformInfoObjectConfigNoManipulationFactory__instance = JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigNoManipulationFactory').new.jinit_TransformInfoObjectConfigNoManipulationFactory_0();
    }
    method jsget_instance() is rw { $jci_TransformInfoObjectConfigNoManipulationFactory or org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigNoManipulationFactory.jclinit; $jsf_TransformInfoObjectConfigNoManipulationFactory__instance }

    method initFields_TransformInfoObjectConfigNoManipulationFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoObjectConfigNoManipulationFactory or org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigNoManipulationFactory.jclinit;
        return $jsf_TransformInfoObjectConfigNoManipulationFactory__instance;
    }
    method jinit_TransformInfoObjectConfigNoManipulationFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoObjectConfigNoManipulationFactory();
        self;
    }
    method getInstance_2($transformInfoInterface is copy, $objectConfigFileAbPath is copy) {
        {
            my $transformInfoObjectConfigData = JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0();
            my $data = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2($transformInfoObjectConfigData.jf_UNCRYPTED_EXTENSION, $transformInfoObjectConfigData.getInstance_0().jf_ENCRYPTED_EXTENSION).get_1($objectConfigFileAbPath);
            return JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig').new.jinit_TransformInfoObjectConfig_2($transformInfoInterface, JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($data));
            CATCH { default {
                my $jcaughtN69954 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69954, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69954;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Could Not Load Object Config', self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN69954);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigNoManipulationFactory', org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigNoManipulationFactory);

