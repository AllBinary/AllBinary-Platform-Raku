# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType
use v6.d;
need JR;
need java::lang::Object;
my $jci_ConstructorUtil;

class org::allbinary::logic::java::anyType::ConstructorUtil is java::lang::Object {

    submethod TWEAK() { $jci_ConstructorUtil or org::allbinary::logic::java::anyType::ConstructorUtil.jclinit; }

    method jclinit() {
        return if $jci_ConstructorUtil;
        $jci_ConstructorUtil = True;
    }

    method initFields_ConstructorUtil() {
        self;
    }
    method jinit_ConstructorUtil_0() {
        self.jinit_Object_0();
        self.initFields_ConstructorUtil();
        self;
    }
    method viewAll_2($myClass is copy, $lineBreak is copy) {
        $jci_ConstructorUtil or org::allbinary::logic::java::anyType::ConstructorUtil.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $constructor = $myClass.getConstructors_0();
        $stringBuffer.append_1('Constructors: ');
        $stringBuffer.append_1($lineBreak);
        {
            my $index = 0;
            loop (; ($index < $constructor.elems); JR.inc('INT', $index, 1)) {
            $stringBuffer.append_1(JR.c('org::allbinary::logic::java::anyType::ConstructorUtil').view_2($constructor[$index], $lineBreak));
        }
        }
        return $stringBuffer.toString_0();
    }
    method view_2($constructor is copy, $lineBreak is copy) {
        $jci_ConstructorUtil or org::allbinary::logic::java::anyType::ConstructorUtil.jclinit;
        if ((($constructor).defined)) {
            my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1($constructor.getName_0());
            my $classes = $constructor.getParameterTypes_0();
            {
                my $index = 0;
                loop (; ($index < $classes.elems); JR.inc('INT', $index, 1)) {
                $stringBuffer.append_1($commonSeps.jf_SPACE);
                $stringBuffer.append_1($classes[$index].getName_0());
                $stringBuffer.append_1($commonSeps.jf_COLON);
                $stringBuffer.appendint_1($index);
            }
            }
            $stringBuffer.append_1($lineBreak);
            return $stringBuffer.toString_0();
        } else {
            return 'Constructor Null';
        }
    }
}


JR.register('org::allbinary::logic::java::anyType::ConstructorUtil', org::allbinary::logic::java::anyType::ConstructorUtil);

