# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig.generator
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGenerator;
my $jci_BasicGenerator;

class org::allbinary::logic::visual::transform::info::objectConfig::generator::BasicGenerator is org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGenerator {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicGenerator or org::allbinary::logic::visual::transform::info::objectConfig::generator::BasicGenerator.jclinit; }

    method jclinit() {
        return if $jci_BasicGenerator;
        $jci_BasicGenerator = True;
        org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGenerator.jclinit;
    }

    method initFields_BasicGenerator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicGenerator_0() {
        self.jinit_TransformInfoObjectConfigGenerator_0();
        self.initFields_BasicGenerator();
        self;
    }
    method process_1($input is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $!jf_logUtil.putF_3('Processing', self, self.jf_commonStrings.jf_PROCESS);
        }
        return $input;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::objectConfig::generator::BasicGenerator', org::allbinary::logic::visual::transform::info::objectConfig::generator::BasicGenerator);

