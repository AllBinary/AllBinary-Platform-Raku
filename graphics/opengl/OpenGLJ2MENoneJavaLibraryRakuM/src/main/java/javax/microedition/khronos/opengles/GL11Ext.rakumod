# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::khronos::opengles::GL;
my $jci_GL11Ext;

role javax::microedition::khronos::opengles::GL11Ext does javax::microedition::khronos::opengles::GL {
}

class javax::microedition::khronos::opengles::GL11Ext_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GL11Ext;
        $jci_GL11Ext = True;
    }
}


JR.register('javax::microedition::khronos::opengles::GL11Ext', javax::microedition::khronos::opengles::GL11Ext);
JR.register('javax::microedition::khronos::opengles::GL11Ext_jstatics', javax::microedition::khronos::opengles::GL11Ext_jstatics);

