# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig.generator
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorInterface;
my $jci_TransformInfoObjectConfigGenerator;

class org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGenerator is java::lang::Object does org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorInterface {
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_TransformInfoObjectConfigGenerator or org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGenerator.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoObjectConfigGenerator;
        $jci_TransformInfoObjectConfigGenerator = True;
    }

    method initFields_TransformInfoObjectConfigGenerator() {
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_TransformInfoObjectConfigGenerator_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoObjectConfigGenerator();
        self;
    }
    method process_1($input is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGenerator', org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGenerator);

