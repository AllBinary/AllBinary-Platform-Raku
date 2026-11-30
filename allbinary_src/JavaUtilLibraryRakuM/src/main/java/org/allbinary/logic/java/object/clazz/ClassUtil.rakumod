# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType.clazz
use v6.d;
need JR;
need java::lang::Object;
my $jci_ClassUtil;

class org::allbinary::logic::java::anyType::clazz::ClassUtil is java::lang::Object {

    submethod TWEAK() { $jci_ClassUtil or org::allbinary::logic::java::anyType::clazz::ClassUtil.jclinit; }

    method jclinit() {
        return if $jci_ClassUtil;
        $jci_ClassUtil = True;
    }

    method initFields_ClassUtil() {
        self;
    }
    method jinit_ClassUtil_0() {
        self.jinit_Object_0();
        self.initFields_ClassUtil();
        self;
    }
    multi method viewAll_2($anyType is copy, $lineBreak is copy where { !.defined || $_ ~~ Str }) {
        $jci_ClassUtil or org::allbinary::logic::java::anyType::clazz::ClassUtil.jclinit;
        if ((($anyType).defined)) {
            return JR.c('org::allbinary::logic::java::anyType::clazz::ClassUtil').viewAll_2(JR.getClass($anyType), $lineBreak);
        } else {
            return 'Object Null';
        }
    }
    multi method viewAll_2($myClass is copy where { !.defined || JR.instanceOf($_, JR.c('java::lang::Class')) }, $lineBreak is copy where { !.defined || $_ ~~ Str }) {
        $jci_ClassUtil or org::allbinary::logic::java::anyType::clazz::ClassUtil.jclinit;
        if ((($myClass).defined)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $classes = $myClass.getClasses_0();
            $stringBuffer.append_1($lineBreak);
            $stringBuffer.append_1('Class: ');
            $stringBuffer.append_1($myClass.getName_0());
            $stringBuffer.append_1(' uses ');
            $stringBuffer.appendint_1($classes.elems);
            $stringBuffer.append_1(' other classes');
            $stringBuffer.append_1($lineBreak);
            $stringBuffer.append_1($lineBreak);
            $stringBuffer.append_1('Classes: ');
            $stringBuffer.append_1($lineBreak);
            {
                my $index = 0;
                loop (; ($index < $classes.elems); JR.inc('INT', $index, 1)) {
                $stringBuffer.append_1('Class: ');
                $stringBuffer.append_1($classes[$index].getName_0());
                $stringBuffer.append_1($lineBreak);
            }
            }
            $stringBuffer.append_1(JR.c('org::allbinary::logic::java::anyType::InterfaceUtil').viewAll_2($myClass, $lineBreak));
            $stringBuffer.append_1($lineBreak);
            $stringBuffer.append_1(JR.c('org::allbinary::logic::java::anyType::ConstructorUtil').viewAll_2($myClass, $lineBreak));
            $stringBuffer.append_1($lineBreak);
            $stringBuffer.append_1(JR.c('org::allbinary::logic::java::anyType::MethodUtil').viewAll_2($myClass, $lineBreak));
            return $stringBuffer.toString_0();
        } else {
            return 'Class Null';
        }
    }
}


JR.register('org::allbinary::logic::java::anyType::clazz::ClassUtil', org::allbinary::logic::java::anyType::clazz::ClassUtil);

