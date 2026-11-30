# Generated Code Do Not Modify
# package org.allbinary.data.tables.staticpages
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::BasicDataTableInterface;
my $jci_StaticPagesEntityInterface;

role org::allbinary::data::tables::staticpages::StaticPagesEntityInterface does org::allbinary::data::tables::BasicDataTableInterface {
}

class org::allbinary::data::tables::staticpages::StaticPagesEntityInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_StaticPagesEntityInterface;
        $jci_StaticPagesEntityInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::data::tables::staticpages::StaticPagesEntityInterface', org::allbinary::data::tables::staticpages::StaticPagesEntityInterface);
JR.register('org::allbinary::data::tables::staticpages::StaticPagesEntityInterface_jstatics', org::allbinary::data::tables::staticpages::StaticPagesEntityInterface_jstatics);
#jdeclare: getFile_2 delete_1 insert_1 update_1

