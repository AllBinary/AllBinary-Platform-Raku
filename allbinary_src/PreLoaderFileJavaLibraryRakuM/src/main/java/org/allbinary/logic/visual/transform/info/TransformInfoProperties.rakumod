# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoProperties;

class org::allbinary::logic::visual::transform::info::TransformInfoProperties is java::lang::Object {
    has $.jf_name is rw = Any;
    has $.jf_label is rw = Any;
    has $.jf_description is rw = Any;
    has $.jf_objectFileName is rw = Any;
    has $.jf_objectConfigFileName is rw = Any;
    has $.jf_templateFileName is rw = Any;

    submethod TWEAK() { $jci_TransformInfoProperties or org::allbinary::logic::visual::transform::info::TransformInfoProperties.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoProperties;
        $jci_TransformInfoProperties = True;
    }

    method initFields_TransformInfoProperties() {
        self;
    }
    method jinit_TransformInfoProperties_6($name is copy, $label is copy, $description is copy, $objectFileName is copy, $objectConfigFileName is copy, $templateFileName is copy) {
        self.jinit_Object_0();
        self.initFields_TransformInfoProperties();
        $!jf_name = $name;
        $!jf_label = $label;
        $!jf_description = $description;
        $!jf_objectFileName = $objectFileName;
        $!jf_templateFileName = $templateFileName;
        $!jf_objectConfigFileName = $objectConfigFileName;
        self;
    }
    method setName_1($value is copy) {
        $!jf_name = $value;
    }
    method setDescription_1($value is copy) {
        $!jf_description = $value;
    }
    method setViewFile_1($value is copy) {
        $!jf_objectFileName = $value;
    }
    method setTemplateFile_1($value is copy) {
        $!jf_templateFileName = $value;
    }
    method setObjectConfigFile_1($value is copy) {
        $!jf_objectConfigFileName = $value;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getLabel_0() {
        return $!jf_label;
    }
    method getDescription_0() {
        return $!jf_description;
    }
    method getViewFile_0() {
        return $!jf_objectFileName;
    }
    method getTemplateFile_0() {
        return $!jf_templateFileName;
    }
    method getObjectConfigFile_0() {
        return $!jf_objectConfigFileName;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoProperties', org::allbinary::logic::visual::transform::info::TransformInfoProperties);

