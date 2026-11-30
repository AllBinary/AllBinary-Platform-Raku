# Generated Code Do Not Modify
# package org.allbinary.business.category.properties
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
need org::allbinary::logic::control::validate::ValidationInterface;
my $jci_CategoryPropertiesInterface;

role org::allbinary::business::category::properties::CategoryPropertiesInterface does org::allbinary::data::tables::TableMappingInterface does org::allbinary::logic::control::validate::ValidationInterface {
}

class org::allbinary::business::category::properties::CategoryPropertiesInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_CategoryPropertiesInterface;
        $jci_CategoryPropertiesInterface = True;
    }
    
    
    
    
    
    
    
}


JR.register('org::allbinary::business::category::properties::CategoryPropertiesInterface', org::allbinary::business::category::properties::CategoryPropertiesInterface);
JR.register('org::allbinary::business::category::properties::CategoryPropertiesInterface_jstatics', org::allbinary::business::category::properties::CategoryPropertiesInterface_jstatics);
#jdeclare: setValue_1 getValue_0 getWebAppPath_0 getPath_1 getFileName_0 isRoot_0 isRealRoot_0

