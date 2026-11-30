# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryBase;
my $jci_TransformInfoObjectConfigAndManipulatorFactory;
my $jsf_TransformInfoObjectConfigAndManipulatorFactory__instance = Any;

class org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory is org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryBase {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformInfoObjectConfigAndManipulatorFactory or org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoObjectConfigAndManipulatorFactory;
        $jci_TransformInfoObjectConfigAndManipulatorFactory = True;
        org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactoryBase.jclinit;
        $jsf_TransformInfoObjectConfigAndManipulatorFactory__instance = JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory').new.jinit_TransformInfoObjectConfigAndManipulatorFactory_0();
    }
    method jsget_instance() is rw { $jci_TransformInfoObjectConfigAndManipulatorFactory or org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory.jclinit; $jsf_TransformInfoObjectConfigAndManipulatorFactory__instance }

    method initFields_TransformInfoObjectConfigAndManipulatorFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoObjectConfigAndManipulatorFactory or org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory.jclinit;
        return $jsf_TransformInfoObjectConfigAndManipulatorFactory__instance;
    }
    method jinit_TransformInfoObjectConfigAndManipulatorFactory_0() {
        self.jinit_TransformInfoObjectConfigAndManipulatorFactoryBase_0();
        self.initFields_TransformInfoObjectConfigAndManipulatorFactory();
        self;
    }
    multi method getInstance_3($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $objectConfigFileAbPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        {
            my $data = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData').getInstance_0().jf_ENCRYPTED_EXTENSION).get_1($objectConfigFileAbPath);
            return self.getInstance_3($abeClientInformation, $transformInfoInterface, JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($data));
            CATCH { default {
                my $jcaughtN71327 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71327, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71327;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Could Not Load Object Config', self.getInstance_0(), self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71327);
                }
            } }
        }
    }
    method getInstance_2($abeClientInformation is copy, $transformInfoInterface is copy) {
        {
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            if (((($transformInfoInterface).defined) && (!$stringValidationUtil.isEmpty_1($transformInfoInterface.getStoreName_0())))) {
                return JR.c('org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig').new.jinit_GenericStoreTransformInfoObjectConfig_2($abeClientInformation, $transformInfoInterface);
            } else {
                return JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig').new.jinit_TransformInfoObjectConfig_1($transformInfoInterface);
            }
            CATCH { default {
                my $jcaughtN71794 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71794, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71794;
            my $error = 'Failed To Get Instance: ';
            if ((($transformInfoInterface).defined)) {
                $error = (JR.s($error) ~ JR.s($transformInfoInterface.getName_0()));
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self.getInstance_0(), self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71794);
                }
            } }
        }
    }
    multi method getInstance_3($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        {
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            if (((($transformInfoInterface).defined) && (!$stringValidationUtil.isEmpty_1($transformInfoInterface.getStoreName_0())))) {
                return JR.c('org::allbinary::logic::visual::transform::info::objectConfig::GenericStoreTransformInfoObjectConfig').new.jinit_GenericStoreTransformInfoObjectConfig_3($abeClientInformation, $transformInfoInterface, $document);
            } else {
                return JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig').new.jinit_TransformInfoObjectConfig_2($transformInfoInterface, $document);
            }
            CATCH { default {
                my $jcaughtN72389 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72389, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72389;
            my $error = 'Failed To Get Instance: ';
            if ((($transformInfoInterface).defined)) {
                $error = (JR.s($error) ~ JR.s($transformInfoInterface.getName_0()));
            }
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self.getInstance_0(), 'getInstance(document)', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN72389);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory', org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory);

