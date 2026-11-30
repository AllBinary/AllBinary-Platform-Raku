# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType.clazz.loader
use v6.d;
need JR;
need java::lang::Object;
my $jci_ClassLoaderUtil;

class org::allbinary::logic::java::anyType::clazz::loader::ClassLoaderUtil is java::lang::Object {

    submethod TWEAK() { $jci_ClassLoaderUtil or org::allbinary::logic::java::anyType::clazz::loader::ClassLoaderUtil.jclinit; }

    method jclinit() {
        return if $jci_ClassLoaderUtil;
        $jci_ClassLoaderUtil = True;
    }

    method initFields_ClassLoaderUtil() {
        self;
    }
    method jinit_ClassLoaderUtil_0() {
        self.jinit_Object_0();
        self.initFields_ClassLoaderUtil();
        self;
    }
    method getName_1($anyType is copy) {
        $jci_ClassLoaderUtil or org::allbinary::logic::java::anyType::clazz::loader::ClassLoaderUtil.jclinit;
        my $classLoader = JR.getClass($anyType).getClassLoader_0();
        if ((($classLoader).defined)) {
            return (JR.s('ClassLoader: ') ~ JR.s(JR.getClass($classLoader).getName_0()));
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Unable to get ClassLoader'));
    }
}


JR.register('org::allbinary::logic::java::anyType::clazz::loader::ClassLoaderUtil', org::allbinary::logic::java::anyType::clazz::loader::ClassLoaderUtil);

