# Generated Code Do Not Modify
use v6.d;
need JR;
need java::lang::Object;
my $jci_AppTest;

class AppTest is java::lang::Object {

    submethod TWEAK() { $jci_AppTest or AppTest.jclinit; }

    method jclinit() {
        return if $jci_AppTest;
        $jci_AppTest = True;
    }

    method initFields_AppTest() {
        self;
    }

    method jinit_AppTest_0() {
        self.jinit_Object_0();
        self.initFields_AppTest();
        self;
    }
    method testAddition_0() {
        JR.c('org::junit::jupiter::api::Assertions').assertEquals_2(2, JR.i32(1 + 1));
    }
    method testStringEquality_0() {
        my $expected = 'Hello World!';
        my $actual = 'Hello World!';
        JR.c('org::junit::jupiter::api::Assertions').assertEquals_2($expected, $actual);
    }
    method testBooleanAssertions_0() {
        JR.c('org::junit::jupiter::api::Assertions').assertTrue_1(True);
        JR.c('org::junit::jupiter::api::Assertions').assertFalse_1(False);
    }
}


JR.register('AppTest', AppTest);

