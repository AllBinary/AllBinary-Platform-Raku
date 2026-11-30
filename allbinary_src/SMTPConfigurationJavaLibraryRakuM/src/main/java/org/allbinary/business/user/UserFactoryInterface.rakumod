# Generated Code Do Not Modify
# package org.allbinary.business.user
use v6.d;
need JR;
need java::lang::Object;
need java::io::Serializable;
my $jci_UserFactoryInterface;

role org::allbinary::business::user::UserFactoryInterface does java::io::Serializable {
}

class org::allbinary::business::user::UserFactoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_UserFactoryInterface;
        $jci_UserFactoryInterface = True;
    }
    
}


JR.register('org::allbinary::business::user::UserFactoryInterface', org::allbinary::business::user::UserFactoryInterface);
JR.register('org::allbinary::business::user::UserFactoryInterface_jstatics', org::allbinary::business::user::UserFactoryInterface_jstatics);
#jdeclare: getInstance_1

