# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
need org::allbinary::logic::visual::transform::TransformInterface;
my $jci_DirectoryDataModel;

class org::allbinary::data::tree::dom::DirectoryDataModel is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface does org::allbinary::logic::visual::transform::TransformInterface {
    has $.jf_fileBasicArrayList is rw = Any;
    has $.jf_transformDocumentInterface is rw = Any;
    has $.jf_NO_TYPE is rw = 0;

    submethod TWEAK() { $jci_DirectoryDataModel or org::allbinary::data::tree::dom::DirectoryDataModel.jclinit; }

    method jclinit() {
        return if $jci_DirectoryDataModel;
        $jci_DirectoryDataModel = True;
    }

    method initFields_DirectoryDataModel() {
        $!jf_NO_TYPE = 0;
        self;
    }
    method jinit_DirectoryDataModel_1($file is copy) {
        self.jinit_Object_0();
        self.initFields_DirectoryDataModel();
        $!jf_fileBasicArrayList = JR.c('org::allbinary::logic::io::file::directory::Directory').getInstance_0().search_1($file);
        $!jf_transformDocumentInterface = JR.c('org::allbinary::logic::visual::transform::data::TransformDocumentFactory').getInstance_0();
        self;
    }
    method getTypeId_0() {
        return $!jf_NO_TYPE;
    }
    method getTransformInfoInterface_0() {
        return Any;
    }
    method setTransformDocumentInterface_1($transformDocumentInterface is copy) {
        $!jf_transformDocumentInterface = $transformDocumentInterface;
    }
    method getTransformDocumentInterface_0() {
        return $!jf_transformDocumentInterface;
    }
    method toXmlNode_1($document is copy) {
        my $dirNode = $document.createElement_1('dir');
        my $size = $!jf_fileBasicArrayList.size_0();
        my $nextFile = Any;
        my $fileNode = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $nextFile = $!jf_fileBasicArrayList.get_1($index);
            $fileNode = JR.c('org::allbinary::data::tree::dom::FileDomDataModel').new.jinit_FileDomDataModel_1($nextFile).toXmlNode_1($document);
            $dirNode.appendChild_1($fileNode);
        }
        }
        return $dirNode;
    }
    method toXmlDoc_0() {
        return self.getTransformDocumentInterface_0().getDoc_0();
    }
    method view_0() {
        my $node = self.toXmlNode_1(self.getTransformDocumentInterface_0().getDoc_0());
        self.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1($node);
        return JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(self.getTransformDocumentInterface_0().getDoc_0());
    }
}


JR.register('org::allbinary::data::tree::dom::DirectoryDataModel', org::allbinary::data::tree::dom::DirectoryDataModel);

