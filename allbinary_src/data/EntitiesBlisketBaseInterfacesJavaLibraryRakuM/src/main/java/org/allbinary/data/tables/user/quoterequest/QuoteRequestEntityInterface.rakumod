# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.quoterequest
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_QuoteRequestEntityInterface;

role org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_QuoteRequestEntityInterface;
        $jci_QuoteRequestEntityInterface = True;
    }
    
    
    
    
    
}


JR.register('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityInterface', org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityInterface);
JR.register('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityInterface_jstatics', org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityInterface_jstatics);
#jdeclare: get_2 getIds_1 deleteWhere_2 insert_1 update_2

