# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document
use v6.d;
need JR;
need java::lang::Object;
my $jci_DocumentToNode;
my $jsf_DocumentToNode__XMLROOT = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>";
my $jsf_DocumentToNode__XMLROOTSTART = '<?xml';
my $jsf_DocumentToNode__XMLROOTEND = '?>';
my $jsf_DocumentToNode__XMLJSPROOTSTART = '<jsp:root';
my $jsf_DocumentToNode__XMLEND = '>';
my $jsf_DocumentToNode__XMLJSPROOTENDSTART = '</jsp:root';

class org::allbinary::data::tree::dom::document::DocumentToNode is java::lang::Object {

    submethod TWEAK() { $jci_DocumentToNode or org::allbinary::data::tree::dom::document::DocumentToNode.jclinit; }

    method jclinit() {
        return if $jci_DocumentToNode;
        $jci_DocumentToNode = True;
    }
    method jsget_XMLROOT() is rw { $jci_DocumentToNode or org::allbinary::data::tree::dom::document::DocumentToNode.jclinit; $jsf_DocumentToNode__XMLROOT }
    method jsget_XMLROOTSTART() is rw { $jci_DocumentToNode or org::allbinary::data::tree::dom::document::DocumentToNode.jclinit; $jsf_DocumentToNode__XMLROOTSTART }
    method jsget_XMLROOTEND() is rw { $jci_DocumentToNode or org::allbinary::data::tree::dom::document::DocumentToNode.jclinit; $jsf_DocumentToNode__XMLROOTEND }
    method jsget_XMLJSPROOTSTART() is rw { $jci_DocumentToNode or org::allbinary::data::tree::dom::document::DocumentToNode.jclinit; $jsf_DocumentToNode__XMLJSPROOTSTART }
    method jsget_XMLEND() is rw { $jci_DocumentToNode or org::allbinary::data::tree::dom::document::DocumentToNode.jclinit; $jsf_DocumentToNode__XMLEND }
    method jsget_XMLJSPROOTENDSTART() is rw { $jci_DocumentToNode or org::allbinary::data::tree::dom::document::DocumentToNode.jclinit; $jsf_DocumentToNode__XMLJSPROOTENDSTART }

    method initFields_DocumentToNode() {
        self;
    }
    method jinit_DocumentToNode_0() {
        self.jinit_Object_0();
        self.initFields_DocumentToNode();
        self;
    }
    method convertDocumentToNodeString_1($documentString is copy) {
        $jci_DocumentToNode or org::allbinary::data::tree::dom::document::DocumentToNode.jclinit;
        $documentString = JR.c('org::allbinary::data::tree::dom::document::DocumentToNode').remove_3($documentString, $jsf_DocumentToNode__XMLJSPROOTSTART, $jsf_DocumentToNode__XMLEND);
        $documentString = JR.c('org::allbinary::data::tree::dom::document::DocumentToNode').remove_3($documentString, $jsf_DocumentToNode__XMLJSPROOTENDSTART, $jsf_DocumentToNode__XMLEND);
        my $replaceXmlRoot = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_2($jsf_DocumentToNode__XMLROOT, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        return $replaceXmlRoot.all_1($documentString);
    }
    method removeXmlDefinitionFromDocumentString_1($documentString is copy) {
        $jci_DocumentToNode or org::allbinary::data::tree::dom::document::DocumentToNode.jclinit;
        return JR.c('org::allbinary::data::tree::dom::document::DocumentToNode').remove_3($documentString, $jsf_DocumentToNode__XMLROOTSTART, $jsf_DocumentToNode__XMLROOTEND);
    }
    method remove_3($documentString is copy, $start is copy, $end is copy) {
        $jci_DocumentToNode or org::allbinary::data::tree::dom::document::DocumentToNode.jclinit;
        my $startIndex = 0;
        while ((!JR.same((($startIndex = $documentString.indexOf_1($start))), JR.i32(-1)))) {
            if (($startIndex >= 0)) {
                my $endIndex = $documentString.indexOf_2($end, $startIndex);
                if (($endIndex >= 0)) {
                    my $startString = $documentString.substring_2(0, $startIndex);
                    my $resultString = $documentString.substring_1(JR.i32($endIndex + 1));
                    return (JR.s($startString) ~ JR.s($resultString));
                }
            }
        }
        return $documentString;
    }
}


JR.register('org::allbinary::data::tree::dom::document::DocumentToNode', org::allbinary::data::tree::dom::document::DocumentToNode);

