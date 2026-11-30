# Generated Code Do Not Modify
# package java.lang.annotation
use v6.d;
need JR;
need java::lang::Object;
my $jci_Annotation;

role java::lang::annotation::Annotation {
}

class java::lang::annotation::Annotation_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_Annotation;
        $jci_Annotation = True;
    }
    
}


JR.register('java::lang::annotation::Annotation', java::lang::annotation::Annotation);
JR.register('java::lang::annotation::Annotation_jstatics', java::lang::annotation::Annotation_jstatics);
#jdeclare: annotationType_0

