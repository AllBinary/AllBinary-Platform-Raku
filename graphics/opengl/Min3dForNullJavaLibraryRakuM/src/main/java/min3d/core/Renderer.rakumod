# Generated Code Do Not Modify
# package min3d.core
use v6.d;
need JR;
need java::lang::Object;
my $jci_Renderer;

role min3d::core::Renderer {
}

class min3d::core::Renderer_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_Renderer;
        $jci_Renderer = True;
    }
    
    
    
}


JR.register('min3d::core::Renderer', min3d::core::Renderer);
JR.register('min3d::core::Renderer_jstatics', min3d::core::Renderer_jstatics);
#jdeclare: onSurfaceCreated_2 onSurfaceChanged_3 onDrawFrame_1

