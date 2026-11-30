# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow.request
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicWorkFlow;

class org::allbinary::logic::control::workflow::request::BasicWorkFlow is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_workFlowDoc is rw = Any;
    has $.jf_workFlowName is rw = Any;
    has $.jf_storeName is rw = Any;

    submethod TWEAK() { $jci_BasicWorkFlow or org::allbinary::logic::control::workflow::request::BasicWorkFlow.jclinit; }

    method jclinit() {
        return if $jci_BasicWorkFlow;
        $jci_BasicWorkFlow = True;
    }

    method initFields_BasicWorkFlow() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_BasicWorkFlow_0() {
        self.jinit_Object_0();
        self.initFields_BasicWorkFlow();
        $!jf_workFlowName = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_workFlowDoc = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
        my $workFlowNode = $!jf_workFlowDoc.createElement_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_WORKFLOW);
        $!jf_workFlowDoc.appendChild_1($workFlowNode);
        self;
    }
    method jinit_BasicWorkFlow_2($hashMap is copy, $pageContext is copy) {
        self.jinit_Object_0();
        self.initFields_BasicWorkFlow();
        my $weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $pageContext);
        $!jf_storeName = $weblisketSession.getStoreName_0();
        my $requestHashMap = JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($pageContext).toHashMap_0();
        $!jf_workFlowName = $requestHashMap.get_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME);
        $!jf_workFlowDoc = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($requestHashMap.get_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_DATA));
        self;
    }
    method jinit_BasicWorkFlow_1($hashMap is copy) {
        self.jinit_Object_0();
        self.initFields_BasicWorkFlow();
        $!jf_workFlowName = $hashMap.get_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME);
        $!jf_storeName = $hashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        $!jf_workFlowDoc = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($hashMap.get_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_DATA));
        self;
    }
    method getName_0() {
        return $!jf_workFlowName;
    }
    method getStoreName_0() {
        return $!jf_storeName;
    }
    method getKey_0() {
        return self.getName_0();
    }
    method toVector_0() {
        my $values = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $values.add_1($!jf_workFlowName);
        $values.add_1($!jf_storeName);
        $values.add_1(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($!jf_workFlowDoc));
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $values.add_1($time);
        $values.add_1($time);
        return $values;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME, $!jf_workFlowName);
        $hashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
        $hashMap.put_2(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_DATA, JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1($!jf_workFlowDoc));
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $hashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED, $time);
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        {
            my $hashMap = self.toHashMap_0();
            my $keySet = $hashMap.keySet_0();
            my $node = $document.createElement_1(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_WORKFLOW);
            my $nameArray = $keySet.toArray_0();
            my $size = $nameArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $name = $nameArray[$index];
                my $value = $hashMap.get_1($name);
                $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $name, $value));
            }
            }
            return $node;
            CATCH { default {
                my $jcaughtN74535 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74535, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74535;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'toXmlNode()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN74535);
                }
            } }
        }
    }
    method toXmlDoc_0() {
        {
            return $!jf_workFlowDoc;
            CATCH { default {
                my $jcaughtN75302 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75302, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75302;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'toXmlDoc()', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN75302);
                }
            } }
        }
    }
    method isValid_0() {
        {
            my $returnBoolean = True;
            if ((!($!jf_workFlowName).defined)) {
                $returnBoolean = False;
            }
            return $returnBoolean;
            CATCH { default {
                my $jcaughtN75518 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75518, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75518;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to validate', self, $!jf_commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN75518);
                }
            } }
        }
    }
    method validationInfo_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((!($!jf_workFlowName).defined)) {
                $stringBuffer.append_1('No WorkFlow name specified.');
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN75854 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75854, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75854;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
                } else {
                    JR.throw($jcaughtN75854);
                }
            } }
        }
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        return Any;
    }
}


JR.register('org::allbinary::logic::control::workflow::request::BasicWorkFlow', org::allbinary::logic::control::workflow::request::BasicWorkFlow);

