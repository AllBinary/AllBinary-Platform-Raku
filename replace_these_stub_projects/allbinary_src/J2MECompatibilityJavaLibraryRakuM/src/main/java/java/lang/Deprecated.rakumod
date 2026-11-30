# Generated Code Do Not Modify
# package java.lang
use v6.d;
need JR;
need java::lang::Object;
my $jci_Deprecated;

class java::lang::Deprecated is java::lang::Object {

    submethod TWEAK() { $jci_Deprecated or java::lang::Deprecated.jclinit; }

    method jclinit() {
        return if $jci_Deprecated;
        $jci_Deprecated = True;
    }

    method initFields_Deprecated() {
        self;
    }

    method jinit_Deprecated_0() {
        self.jinit_Object_0();
        self.initFields_Deprecated();
        self;
    }
}


JR.register('java::lang::Deprecated', java::lang::Deprecated);

