# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
use v6.d;
need JR;
need java::lang::Object;
my $jci_RequestParams;

class org::allbinary::logic::communication::http::request::RequestParams is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_map is rw = Any;
    has $.jf_KEY is rw = Any;
    has $.jf_VALUE is rw = Any;

    submethod TWEAK() { $jci_RequestParams or org::allbinary::logic::communication::http::request::RequestParams.jclinit; }

    method jclinit() {
        return if $jci_RequestParams;
        $jci_RequestParams = True;
    }

    method initFields_RequestParams() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_KEY = 'Key: ';
        $!jf_VALUE = ' Value: ';
        self;
    }
    method jinit_RequestParams_0() {
        self.jinit_Object_0();
        self.initFields_RequestParams();
        $!jf_logUtil.putF_3('New RequestParams Size: 0', self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self;
    }
    multi method jinit_RequestParams_1($request is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        self.jinit_Object_0();
        self.initFields_RequestParams();
        $!jf_map = $request.getParameterMap_0();
        $!jf_logUtil.putF_3((JR.s('RequestParams Size: ') ~ JR.str(self.getMap_0().keySet_0().size_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self;
    }
    multi method jinit_RequestParams_1($pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        self.jinit_Object_0();
        self.initFields_RequestParams();
        $!jf_map = $pageContext.getRequest_0().getParameterMap_0();
        $!jf_logUtil.putF_3((JR.s('Request Params Size: ') ~ JR.str(self.getMap_0().keySet_0().size_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self;
    }
    method setMap_1($map is copy) {
        $!jf_map = $map;
    }
    method getMap_0() {
        return $!jf_map;
    }
    method toXmlNode_1($document is copy) {
        {
            my $node = $document.createElement_1(JR.c('org::allbinary::logic::communication::http::request::RequestData').jsget_REQUEST);
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $keys = $!jf_map.keySet_0();
            my $keyArray = $keys.toArray_0();
            my $size = $keyArray.elems;
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                my $key = $keyArray[$i];
                my $values = $!jf_map.get_1($key);
                $stringBuffer.delete_2(0, $stringBuffer.length_0());
                $stringBuffer.append_1($!jf_KEY);
                $stringBuffer.append_1($key);
                $stringBuffer.append_1($!jf_VALUE);
                $stringBuffer.append_1($values[0]);
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'toXmlNode(document)');
                $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_4($document, JR.c('org::allbinary::logic::communication::http::request::RequestData').jsget_PARAMETER, JR.newString($key), JR.newString($values[0])));
            }
            }
            return $node;
            CATCH { default {
                my $jcaughtN70097 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70097, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70097;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'toXmlNode(document)', $e);
            return Any;
                } else {
                    JR.throw($jcaughtN70097);
                }
            } }
        }
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $keys = $!jf_map.keySet_0();
        my $keyArray = $keys.toArray_0();
        my $size = $keyArray.elems;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $key = $keyArray[$i];
            my $values = $!jf_map.get_1($key);
            $hashMap.put_2(JR.newString($key), JR.newString($values[0]));
        }
        }
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1('RequestParams: ');
        $stringBuffer.append_1($!jf_map.toString_0());
        $stringBuffer.append_1("\ntoHashMap: ");
        $stringBuffer.append_1($hashMap.toString_0());
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'toHashMap()');
        return $hashMap;
    }
}


JR.register('org::allbinary::logic::communication::http::request::RequestParams', org::allbinary::logic::communication::http::request::RequestParams);

