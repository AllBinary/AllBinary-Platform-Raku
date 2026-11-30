# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransformInfoPropertiesDocument;

class org::allbinary::logic::visual::transform::info::dom::TransformInfoPropertiesDocument is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_document is rw = Any;

    submethod TWEAK() { $jci_TransformInfoPropertiesDocument or org::allbinary::logic::visual::transform::info::dom::TransformInfoPropertiesDocument.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoPropertiesDocument;
        $jci_TransformInfoPropertiesDocument = True;
    }

    method initFields_TransformInfoPropertiesDocument() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TransformInfoPropertiesDocument_1($filePath is copy) {
        self.jinit_Object_0();
        self.initFields_TransformInfoPropertiesDocument();
        my $xmlFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($filePath);
        $!jf_document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentFileHelper').createDocument_1($xmlFile);
        self;
    }
    method toTransformInfoPropertiesHashMap_0() {
        {
            my $transformInfoPropertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $transformInfosNode = $!jf_document.getElementsByTagName_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfosData').getInstance_0().jf_NAME).item_1(0);
            my $transformInfosChildNodeList = $transformInfosNode.getChildNodes_0();
            my $transformInfoNodeVector = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodes_2(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_NAME, $transformInfosChildNodeList);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Size: ') ~ JR.str($transformInfoNodeVector.size_0())), self, 'toTransformInfoPropertiesHashMap()');
            }
            my $size = $transformInfoNodeVector.size_0();
            my $node = Any;
            my $transformInfoProperties = Any;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $node = $transformInfoNodeVector.get_1($index);
                $transformInfoProperties = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoPropertiesFactory').getInstance_0().getInstance_1($node);
                $transformInfoPropertiesHashMap.put_2($transformInfoProperties.getName_0(), $transformInfoProperties);
            }
            }
            return $transformInfoPropertiesHashMap;
            CATCH { default {
                my $jcaughtN71325 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71325, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71325;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'toTransformInfoPropertiesHashMap()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71325);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::visual::transform::info::dom::TransformInfoPropertiesDocument', org::allbinary::logic::visual::transform::info::dom::TransformInfoPropertiesDocument);

