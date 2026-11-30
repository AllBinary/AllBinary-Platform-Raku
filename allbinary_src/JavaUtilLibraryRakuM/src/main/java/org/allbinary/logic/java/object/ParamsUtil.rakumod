# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType
use v6.d;
need JR;
need java::lang::Object;
my $jci_ParamsUtil;

class org::allbinary::logic::java::anyType::ParamsUtil is java::lang::Object {

    submethod TWEAK() { $jci_ParamsUtil or org::allbinary::logic::java::anyType::ParamsUtil.jclinit; }

    method jclinit() {
        return if $jci_ParamsUtil;
        $jci_ParamsUtil = True;
    }

    method initFields_ParamsUtil() {
        self;
    }
    method jinit_ParamsUtil_0() {
        self.jinit_Object_0();
        self.initFields_ParamsUtil();
        self;
    }
    method viewParams_1($params is copy) {
        $jci_ParamsUtil or org::allbinary::logic::java::anyType::ParamsUtil.jclinit;
        if ((($params).defined)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            {
                my $index = 0;
                loop (; ($index < $params.elems); JR.inc('INT', $index, 1)) {
                $stringBuffer.append_1(' ');
                $stringBuffer.append_1($params[$index].getName_0());
            }
            }
            return $stringBuffer.toString_0();
        } else {
            return 'Params Null';
        }
    }
}


JR.register('org::allbinary::logic::java::anyType::ParamsUtil', org::allbinary::logic::java::anyType::ParamsUtil);

