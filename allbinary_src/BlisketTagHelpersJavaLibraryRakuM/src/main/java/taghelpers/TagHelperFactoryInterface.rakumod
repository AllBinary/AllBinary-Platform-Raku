# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_TagHelperFactoryInterface;

role taghelpers::TagHelperFactoryInterface {
}

class taghelpers::TagHelperFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TagHelperFactoryInterface;
        $jci_TagHelperFactoryInterface = True;
    }
    
}


JR.register('taghelpers::TagHelperFactoryInterface', taghelpers::TagHelperFactoryInterface);
JR.register('taghelpers::TagHelperFactoryInterface_jstatics', taghelpers::TagHelperFactoryInterface_jstatics);
#jdeclare: getInstance_2

