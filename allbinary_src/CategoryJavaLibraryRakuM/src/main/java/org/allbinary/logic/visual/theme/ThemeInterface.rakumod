# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tables::TableMappingInterface;
my $jci_ThemeInterface;

role org::allbinary::logic::visual::theme::ThemeInterface does org::allbinary::data::tables::TableMappingInterface {
}

class org::allbinary::logic::visual::theme::ThemeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ThemeInterface;
        $jci_ThemeInterface = True;
    }
    
    
    
    
}


JR.register('org::allbinary::logic::visual::theme::ThemeInterface', org::allbinary::logic::visual::theme::ThemeInterface);
JR.register('org::allbinary::logic::visual::theme::ThemeInterface_jstatics', org::allbinary::logic::visual::theme::ThemeInterface_jstatics);
#jdeclare: getName_0 getPath_0 getPreviewImageName_0 getPreviewImagePath_0

