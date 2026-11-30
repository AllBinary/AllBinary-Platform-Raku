# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_FileDomDataModel;

class org::allbinary::data::tree::dom::FileDomDataModel is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_file is rw = Any;

    submethod TWEAK() { $jci_FileDomDataModel or org::allbinary::data::tree::dom::FileDomDataModel.jclinit; }

    method jclinit() {
        return if $jci_FileDomDataModel;
        $jci_FileDomDataModel = True;
    }

    method initFields_FileDomDataModel() {
        self;
    }
    method jinit_FileDomDataModel_1($file is copy) {
        self.jinit_Object_0();
        self.initFields_FileDomDataModel();
        $!jf_file = $file;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $tableMappingInterface = JR.c('org::allbinary::data::tree::dom::FileTableMapping').new.jinit_FileTableMapping_1($!jf_file);
        my $hashMap = $tableMappingInterface.toHashMap_0();
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, 'file', $hashMap);
    }
}


JR.register('org::allbinary::data::tree::dom::FileDomDataModel', org::allbinary::data::tree::dom::FileDomDataModel);

