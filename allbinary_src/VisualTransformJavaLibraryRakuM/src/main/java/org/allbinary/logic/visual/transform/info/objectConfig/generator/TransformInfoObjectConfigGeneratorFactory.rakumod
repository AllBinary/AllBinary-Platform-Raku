# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig.generator
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactoryInterface;
my $jci_TransformInfoObjectConfigGeneratorFactory;
my $jsf_TransformInfoObjectConfigGeneratorFactory__instance = Any;

class org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory is java::lang::Object does org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactoryInterface {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformInfoObjectConfigGeneratorFactory or org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoObjectConfigGeneratorFactory;
        $jci_TransformInfoObjectConfigGeneratorFactory = True;
        $jsf_TransformInfoObjectConfigGeneratorFactory__instance = JR.c('org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory').new.jinit_TransformInfoObjectConfigGeneratorFactory_0();
    }
    method jsget_instance() is rw { $jci_TransformInfoObjectConfigGeneratorFactory or org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory.jclinit; $jsf_TransformInfoObjectConfigGeneratorFactory__instance }

    method initFields_TransformInfoObjectConfigGeneratorFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoObjectConfigGeneratorFactory or org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory.jclinit;
        return $jsf_TransformInfoObjectConfigGeneratorFactory__instance;
    }
    method jinit_TransformInfoObjectConfigGeneratorFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoObjectConfigGeneratorFactory();
        self;
    }
    method getInstance_1($transformInfoInterface is copy) {
        my $type = $transformInfoInterface.getObjectConfigInterface_0().getOutputTypeName_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3((JR.s('Generating Instance for type: ') ~ JR.s($type)), self, $commonStrings.jf_GET_INSTANCE);
        }
        if ((((!($type).defined) || ($type.compareTo_1(JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0().jf_RESPONSE) == 0)) || $transformInfoInterface.isChild_0())) {
            return JR.c('org::allbinary::logic::visual::transform::info::objectConfig::generator::BasicGenerator').new.jinit_BasicGenerator_0();
        } elsif (($type.compareTo_1(JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0().jf_FILE) == 0)) {
            return JR.c('org::allbinary::logic::visual::transform::info::objectConfig::generator::StoreFileGenerator').new.jinit_StoreFileGenerator_1($transformInfoInterface);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Such TransformInfoObjectConfigGenerator Type'));
        }
    }
}


JR.register('org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory', org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory);

