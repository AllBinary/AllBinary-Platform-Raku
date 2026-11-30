# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType
use v6.d;
need JR;
need java::lang::Object;
my $jci_MethodUtil;

class org::allbinary::logic::java::anyType::MethodUtil is java::lang::Object {

    submethod TWEAK() { $jci_MethodUtil or org::allbinary::logic::java::anyType::MethodUtil.jclinit; }

    method jclinit() {
        return if $jci_MethodUtil;
        $jci_MethodUtil = True;
    }

    method initFields_MethodUtil() {
        self;
    }
    method jinit_MethodUtil_0() {
        self.jinit_Object_0();
        self.initFields_MethodUtil();
        self;
    }
    method viewAll_2($myClass is copy, $lineBreak is copy) {
        $jci_MethodUtil or org::allbinary::logic::java::anyType::MethodUtil.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $method = $myClass.getMethods_0();
        $stringBuffer.append_1('Methods: ');
        $stringBuffer.append_1($lineBreak);
        {
            my $index = 0;
            loop (; ($index < $method.elems); JR.inc('INT', $index, 1)) {
            $stringBuffer.append_1($method[$index].getReturnType_0().getName_0());
            $stringBuffer.append_1(' ');
            $stringBuffer.append_1($method[$index].getName_0());
            $stringBuffer.append_1('(');
            JR.c('org::allbinary::logic::java::anyType::ParamsUtil').viewParams_1($method[$index].getParameterTypes_0());
            $stringBuffer.append_1(')');
            $stringBuffer.append_1($lineBreak);
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::java::anyType::MethodUtil', org::allbinary::logic::java::anyType::MethodUtil);

