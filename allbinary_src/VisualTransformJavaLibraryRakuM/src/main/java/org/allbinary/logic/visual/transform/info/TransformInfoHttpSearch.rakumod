# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::TransformInfoHttp;
my $jci_TransformInfoHttpSearch;

class org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch is org::allbinary::logic::visual::transform::info::TransformInfoHttp {

    submethod TWEAK() { $jci_TransformInfoHttpSearch or org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoHttpSearch;
        $jci_TransformInfoHttpSearch = True;
        org::allbinary::logic::visual::transform::info::TransformInfoHttp.jclinit;
    }

    method initFields_TransformInfoHttpSearch() {
        self;
    }
    method jinit_TransformInfoHttpSearch_1($searchRequest is copy) {
        self.jinit_TransformInfoHttp_2($searchRequest.getPropertiesHashMap_0(), $searchRequest.getPageContext_0());
        self.initFields_TransformInfoHttpSearch();
        if ((($searchRequest.getStoreFront_0().getName_0()).defined)) {
            self.setStoreName_1($searchRequest.getStoreFront_0().getName_0());
        } else {
            self.setStoreName_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        }
        my $dataFileName = $searchRequest.getXslFile_0();
        self.setTemplateFile_1($dataFileName);
        self;
    }
    method getPath_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
        $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
        $stringBuffer.append_1(self.getStoreName_0());
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        return $stringBuffer.toString_0();
    }
    method getTemplateFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(self.getPath_0(), self.getTemplateFile_0());
    }
    method getObjectConfigFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(self.getPath_0(), self.getObjectConfigFile_0());
    }
    method getDataFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(self.getPath_0(), self.getDataFile_0());
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch', org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch);

