# Generated Code Do Not Modify
# package org.allbinary.data.tables.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoEntityBuilder;

class org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder is java::lang::Object {

    submethod TWEAK() { $jci_TransformInfoEntityBuilder or org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoEntityBuilder;
        $jci_TransformInfoEntityBuilder = True;
    }

    method initFields_TransformInfoEntityBuilder() {
        self;
    }

    method jinit_TransformInfoEntityBuilder_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoEntityBuilder();
        self;
    }
    method getInstance_0() {
        $jci_TransformInfoEntityBuilder or org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder.jclinit;
        return JR.c('org::allbinary::data::tables::transform::info::TransformInfoEntityFactory').getInstance_3(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory').getInstance_0(), JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory').getInstance_0(), JR.c('org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreFactory').getInstance_0());
    }
}


JR.register('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder', org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder);

