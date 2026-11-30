# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::context::AbContext;
need org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface;
my $jci_TransformInfoBasic;

class org::allbinary::logic::visual::transform::info::TransformInfoBasic is org::allbinary::business::context::AbContext does org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface {
    has $.jf_storeFrontInterface is rw = Any;

    submethod TWEAK() { $jci_TransformInfoBasic or org::allbinary::logic::visual::transform::info::TransformInfoBasic.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoBasic;
        $jci_TransformInfoBasic = True;
        org::allbinary::business::context::AbContext.jclinit;
    }

    method initFields_TransformInfoBasic() {
        self;
    }
    method jinit_TransformInfoBasic_3($storeFrontInterface is copy, $propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_AbContext_2($propertiesHashMap, $pageContext);
        self.initFields_TransformInfoBasic();
        $!jf_storeFrontInterface = $storeFrontInterface;
        self;
    }
    method getStoreName_0() {
        return $!jf_storeFrontInterface.getName_0();
    }
    method log_0() {
        return self.jf_commonStrings.jf_NOT_IMPLEMENTED;
    }
    method override_1($hashMap is copy) {
    }
    method getName_0() {
        return Any;
    }
    method getObjectFile_0() {
        return Any;
    }
    method getObject_0() {
        return Any;
    }
    method getObjectConfigInterface_0() {
        return Any;
    }
    method setObjectConfigInterface_1($transformInfoObjectConfigInterface is copy) {
    }
    method getTemplateFilePath_0() {
        return Any;
    }
    method getTemplateFile_0() {
        return Any;
    }
    method getTemplate_0() {
        return Any;
    }
    method getDataFilePath_0() {
        return Any;
    }
    method getDataFile_0() {
        return Any;
    }
    method getDataDocument_0() {
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1(self.jf_commonStrings.jf_NOT_IMPLEMENTED));
    }
    method setName_1($value is copy) {
    }
    method setStoreName_1($value is copy) {
    }
    method setObjectFile_1($value is copy) {
    }
    method setObject_1($anyType is copy) {
    }
    method setObjectConfigFile_1($value is copy) {
    }
    method setTemplateFile_1($value is copy) {
    }
    method setTemplate_1($value is copy) {
    }
    method setDataFile_1($value is copy) {
    }
    method setData_1($value is copy) {
    }
    method setChild_0() {
    }
    method isChild_0() {
        return True;
    }
    method getImportUriPath_0() {
        return Any;
    }
    method setImportUriPath_1($importUriPath is copy) {
    }
    method getKey_0() {
        return Any;
    }
    method toVector_0() {
        return Any;
    }
    method toHashMap_0() {
        return Any;
    }
    method getWeblisketSession_0() {
        return self.org::allbinary::business::context::AbContext::getWeblisketSession_0();
    }
    method getPageContext_0() {
        return self.org::allbinary::business::context::AbContext::getPageContext_0();
    }
    method getPropertiesHashMap_0() {
        return self.org::allbinary::business::context::AbContext::getPropertiesHashMap_0();
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoBasic', org::allbinary::logic::visual::transform::info::TransformInfoBasic);

