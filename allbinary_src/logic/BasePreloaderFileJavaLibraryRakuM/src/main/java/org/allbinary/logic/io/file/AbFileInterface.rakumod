# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbFileInterface;

role org::allbinary::logic::io::file::AbFileInterface {
}

class org::allbinary::logic::io::file::AbFileInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AbFileInterface;
        $jci_AbFileInterface = True;
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


JR.register('org::allbinary::logic::io::file::AbFileInterface', org::allbinary::logic::io::file::AbFileInterface);
JR.register('org::allbinary::logic::io::file::AbFileInterface_jstatics', org::allbinary::logic::io::file::AbFileInterface_jstatics);
#jdeclare: canRead_0 canWrite_0 createNewFile_0 delete_0 deleteOnExit_0 exists_0 getAbsolutePath_0 getCanonicalPath_0 getParent_0 getPath_0 isAbsolute_0 isDirectory_0 isFile_0 isHidden_0 lastModified_0 length_0 list_0 listWithFilter_1 mkdir_0 mkdirs_0 setLastModified_1 setReadOnly_0 toString_0 toURI_0

