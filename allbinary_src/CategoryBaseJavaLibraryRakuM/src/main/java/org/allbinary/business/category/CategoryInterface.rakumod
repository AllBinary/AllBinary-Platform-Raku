# Generated Code Do Not Modify
# package org.allbinary.business.category
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
need org::allbinary::logic::control::validate::ValidationInterface;
my $jci_CategoryInterface;

role org::allbinary::business::category::CategoryInterface does org::allbinary::data::tables::TableMappingInterface does org::allbinary::logic::control::validate::ValidationInterface {
}

class org::allbinary::business::category::CategoryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CategoryInterface;
        $jci_CategoryInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::business::category::CategoryInterface', org::allbinary::business::category::CategoryInterface);
JR.register('org::allbinary::business::category::CategoryInterface_jstatics', org::allbinary::business::category::CategoryInterface_jstatics);
#jdeclare: getChildNodes_0 addChildProperty_1 addChild_1 removeChild_1 isLeaf_0 getProperties_0 setProperties_1 getHierarchy_0 setHierarchy_1 getPath_0 getFilePath_0 getWebAppPath_0 getRootFilePath_0 log_0

