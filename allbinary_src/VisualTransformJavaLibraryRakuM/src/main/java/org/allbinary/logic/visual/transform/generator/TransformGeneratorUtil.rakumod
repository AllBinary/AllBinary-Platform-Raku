# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.generator
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformGeneratorUtil;
my $jsf_TransformGeneratorUtil__instance = Any;

class org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformGeneratorUtil or org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil.jclinit; }

    method jclinit() {
        return if $jci_TransformGeneratorUtil;
        $jci_TransformGeneratorUtil = True;
        $jsf_TransformGeneratorUtil__instance = JR.c('org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil').new.jinit_TransformGeneratorUtil_0();
    }
    method jsget_instance() is rw { $jci_TransformGeneratorUtil or org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil.jclinit; $jsf_TransformGeneratorUtil__instance }

    method initFields_TransformGeneratorUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransformGeneratorUtil or org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil.jclinit;
        return $jsf_TransformGeneratorUtil__instance;
    }
    method jinit_TransformGeneratorUtil_0() {
        self.jinit_Object_0();
        self.initFields_TransformGeneratorUtil();
        self;
    }
    multi method generate_3($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $transformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }, $ownerTransformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Generating View: ') ~ JR.s($transformInfoInterface.getName_0())), self, 'generate()');
            }
            my $componentInterface = JR.c('org::allbinary::logic::visual::transform::TransformFactory').getInstance_0().getInstance_3($abeClientInformation, $transformInfoInterface.getName_0(), $ownerTransformInfoInterface);
            my $result = $componentInterface.view_0();
            my $httpTransformInfoInterface = $componentInterface.getTransformInfoInterface_0();
            my $inputOutputTypeData = JR.c('org::allbinary::logic::io::InputOutputTypeData').getInstance_0();
            if (($result.indexOf_1('<HTML>') >= 0)) {
                $httpTransformInfoInterface.getPropertiesHashMap_0().put_2($inputOutputTypeData.jf_NAME, $inputOutputTypeData.jf_DEFAULT);
            } else {
                $httpTransformInfoInterface.getPropertiesHashMap_0().put_2($inputOutputTypeData.jf_NAME, $inputOutputTypeData.jf_DEFAULT_FRAGMENT);
            }
            JR.c('org::allbinary::logic::visual::transform::info::objectConfig::generator::StoreFileGenerator').new.jinit_StoreFileGenerator_1($componentInterface.getTransformInfoInterface_0()).process_1($result);
            CATCH { default {
                my $jcaughtN70868 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70868, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70868;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate a view', self, 'generate()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70868);
                }
            } }
        }
    }
    multi method generate_3($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $transformInfoDomNode is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoDomNode')) }, $ownerTransformInfoInterface is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::visual::transform::info::TransformInfoInterface')) }) {
        self.generate_3($abeClientInformation, $transformInfoDomNode.getTransformInfoInterface_0(), $ownerTransformInfoInterface);
    }
}


JR.register('org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil', org::allbinary::logic::visual::transform::generator::TransformGeneratorUtil);

