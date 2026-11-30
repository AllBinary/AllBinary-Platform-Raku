# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicErrorNodeUtil;

class org::allbinary::data::tree::dom::BasicErrorNodeUtil is java::lang::Object {

    submethod TWEAK() { $jci_BasicErrorNodeUtil or org::allbinary::data::tree::dom::BasicErrorNodeUtil.jclinit; }

    method jclinit() {
        return if $jci_BasicErrorNodeUtil;
        $jci_BasicErrorNodeUtil = True;
    }

    method initFields_BasicErrorNodeUtil() {
        self;
    }
    method jinit_BasicErrorNodeUtil_0() {
        self.jinit_Object_0();
        self.initFields_BasicErrorNodeUtil();
        self;
    }
    method get_2($document is copy, $errorText is copy) {
        $jci_BasicErrorNodeUtil or org::allbinary::data::tree::dom::BasicErrorNodeUtil.jclinit;
        {
            my $node = $document.createElement_1(JR.c('org::allbinary::business::error::ErrorData').getInstance_0().jf_NAME);
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::error::ErrorData').getInstance_0().jf_TEXT, $errorText));
            return $node;
            CATCH { default {
                my $jcaughtN66901 = JR.caught($_);
                if (JR.instanceOf($jcaughtN66901, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN66901;
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Error Node Creation Failure'));
                } else {
                    JR.throw($jcaughtN66901);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tree::dom::BasicErrorNodeUtil', org::allbinary::data::tree::dom::BasicErrorNodeUtil);

