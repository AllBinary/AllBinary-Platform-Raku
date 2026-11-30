# Generated Code Do Not Modify
use v6.d;
need JR;
need java::lang::Object;
my $jci_BooleanTest;

class BooleanTest is java::lang::Object {

    submethod TWEAK() { $jci_BooleanTest or BooleanTest.jclinit; }

    method jclinit() {
        return if $jci_BooleanTest;
        $jci_BooleanTest = True;
    }

    method initFields_BooleanTest() {
        self;
    }

    method jinit_BooleanTest_0() {
        self.jinit_Object_0();
        self.initFields_BooleanTest();
        self;
    }
}


JR.register('BooleanTest', BooleanTest);

