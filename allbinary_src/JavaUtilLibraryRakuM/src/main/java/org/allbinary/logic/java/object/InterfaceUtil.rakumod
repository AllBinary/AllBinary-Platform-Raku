# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType
use v6.d;
need JR;
need java::lang::Object;
my $jci_InterfaceUtil;

class org::allbinary::logic::java::anyType::InterfaceUtil is java::lang::Object {

    submethod TWEAK() { $jci_InterfaceUtil or org::allbinary::logic::java::anyType::InterfaceUtil.jclinit; }

    method jclinit() {
        return if $jci_InterfaceUtil;
        $jci_InterfaceUtil = True;
    }

    method initFields_InterfaceUtil() {
        self;
    }
    method jinit_InterfaceUtil_0() {
        self.jinit_Object_0();
        self.initFields_InterfaceUtil();
        self;
    }
    method viewAll_2($myClass is copy, $lineBreak is copy) {
        $jci_InterfaceUtil or org::allbinary::logic::java::anyType::InterfaceUtil.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $interfaces = $myClass.getInterfaces_0();
        $stringBuffer.append_1($lineBreak);
        $stringBuffer.append_1('Interfaces: ');
        $stringBuffer.append_1($lineBreak);
        {
            my $index = 0;
            loop (; ($index < $interfaces.elems); JR.inc('INT', $index, 1)) {
            $stringBuffer.append_1('Interface: ');
            $stringBuffer.append_1($interfaces[$index].getName_0());
            $stringBuffer.append_1($lineBreak);
        }
        }
        return $stringBuffer.toString_0();
    }
    method getClass_2($interfaceName is copy, $interfaces is copy) {
        $jci_InterfaceUtil or org::allbinary::logic::java::anyType::InterfaceUtil.jclinit;
        if ((((($interfaceName).defined) && (($interfaces).defined)) && ($interfaces.elems > 0))) {
            {
                my $index = 0;
                loop (; ($index < $interfaces.elems); JR.inc('INT', $index, 1)) {
                if (($interfaces[$index].getName_0().indexOf_1($interfaceName) >= 0)) {
                    return $interfaces[$index];
                }
            }
            }
        }
        return Any;
    }
    multi method isImplemented_2($clazz is copy where { !.defined || JR.instanceOf($_, JR.c('java::lang::Class')) }, $anyType is copy) {
        $jci_InterfaceUtil or org::allbinary::logic::java::anyType::InterfaceUtil.jclinit;
        my $classes = JR.getClass($anyType).getInterfaces_0();
        {
            my $index = 0;
            loop (; ($index < $classes.elems); JR.inc('INT', $index, 1)) {
            if (($clazz.getName_0().compareTo_1($classes[$index].getName_0()) == 0)) {
                return True;
            }
        }
        }
        return False;
    }
    multi method isImplemented_2($className is copy where { !.defined || $_ ~~ Str }, $anyType is copy) {
        $jci_InterfaceUtil or org::allbinary::logic::java::anyType::InterfaceUtil.jclinit;
        my $classes = JR.getClass($anyType).getInterfaces_0();
        {
            my $index = 0;
            loop (; ($index < $classes.elems); JR.inc('INT', $index, 1)) {
            if (($classes[$index].getName_0().indexOf_1($className) == 0)) {
                return True;
            }
        }
        }
        return False;
    }
    method isImplementedView_2($clazz is copy, $anyType is copy) {
        $jci_InterfaceUtil or org::allbinary::logic::java::anyType::InterfaceUtil.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $classes = JR.getClass($anyType).getInterfaces_0();
        $stringBuffer.append_1("isImplementedView: \n");
        {
            my $index = 0;
            loop (; ($index < $classes.elems); JR.inc('INT', $index, 1)) {
            $stringBuffer.append_1($clazz.getName_0());
            $stringBuffer.append_1(' should be = ');
            $stringBuffer.append_1($classes[$index].getName_0());
            $stringBuffer.append_1($classes[$index].getName_0());
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        }
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::logic::java::anyType::InterfaceUtil', org::allbinary::logic::java::anyType::InterfaceUtil);

