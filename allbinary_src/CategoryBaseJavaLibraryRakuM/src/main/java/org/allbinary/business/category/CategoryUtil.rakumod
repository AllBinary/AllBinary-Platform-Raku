# Generated Code Do Not Modify
# package org.allbinary.business.category
use v6.d;
need JR;
need java::lang::Object;
my $jci_CategoryUtil;

class org::allbinary::business::category::CategoryUtil is java::lang::Object {

    submethod TWEAK() { $jci_CategoryUtil or org::allbinary::business::category::CategoryUtil.jclinit; }

    method jclinit() {
        return if $jci_CategoryUtil;
        $jci_CategoryUtil = True;
    }

    method initFields_CategoryUtil() {
        self;
    }
    method jinit_CategoryUtil_0() {
        self.jinit_Object_0();
        self.initFields_CategoryUtil();
        self;
    }
    method getPathLevel_1($categoryPath is copy) {
        $jci_CategoryUtil or org::allbinary::business::category::CategoryUtil.jclinit;
        my $count = JR.c('org::apache::commons::lang3::StringUtils').countMatches_2($categoryPath.toString_0(), JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        return $count;
    }
    method getNameFromNode_1($node is copy) {
        $jci_CategoryUtil or org::allbinary::business::category::CategoryUtil.jclinit;
        my $attributes = $node.getAttributes_0();
        my $attrNode = $attributes.getNamedItem_1(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_LABEL);
        if ((($attrNode).defined)) {
            return $attrNode.getValue_0();
        } else {
            my $labelNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNodeNoThrow_2(JR.c('org::allbinary::business::category::CategoryData').getInstance_0().jf_LABEL, $node.getChildNodes_0());
            if ((($labelNode).defined)) {
                return JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($labelNode);
            }
        }
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
}


JR.register('org::allbinary::business::category::CategoryUtil', org::allbinary::business::category::CategoryUtil);

