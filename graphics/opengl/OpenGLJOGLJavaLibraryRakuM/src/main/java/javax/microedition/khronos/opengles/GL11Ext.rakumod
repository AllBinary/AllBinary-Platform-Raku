# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::khronos::opengles::GL;
my $jci_GL11Ext;
my $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES = 35742;
my $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_OES = 34884;
my $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_POINTER_OES = 34889;
my $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_SIZE_OES = 34886;
my $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_STRIDE_OES = 34888;
my $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_TYPE_OES = 34887;
my $jsf_GL11Ext__GL_MATRIX_PALETTE_OES = 34880;
my $jsf_GL11Ext__GL_MAX_PALETTE_MATRICES_OES = 34882;
my $jsf_GL11Ext__GL_MAX_VERTEX_UNITS_OES = 34468;
my $jsf_GL11Ext__GL_TEXTURE_CROP_RECT_OES = 35741;
my $jsf_GL11Ext__GL_WEIGHT_ARRAY_BUFFER_BINDING_OES = 34974;
my $jsf_GL11Ext__GL_WEIGHT_ARRAY_OES = 34477;
my $jsf_GL11Ext__GL_WEIGHT_ARRAY_POINTER_OES = 34476;
my $jsf_GL11Ext__GL_WEIGHT_ARRAY_SIZE_OES = 34475;
my $jsf_GL11Ext__GL_WEIGHT_ARRAY_STRIDE_OES = 34474;
my $jsf_GL11Ext__GL_WEIGHT_ARRAY_TYPE_OES = 34473;

role javax::microedition::khronos::opengles::GL11Ext does javax::microedition::khronos::opengles::GL {
}

class javax::microedition::khronos::opengles::GL11Ext_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GL11Ext;
        $jci_GL11Ext = True;
    }
    method jsget_GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES }
    method jsget_GL_MATRIX_INDEX_ARRAY_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_OES }
    method jsget_GL_MATRIX_INDEX_ARRAY_POINTER_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_POINTER_OES }
    method jsget_GL_MATRIX_INDEX_ARRAY_SIZE_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_SIZE_OES }
    method jsget_GL_MATRIX_INDEX_ARRAY_STRIDE_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_STRIDE_OES }
    method jsget_GL_MATRIX_INDEX_ARRAY_TYPE_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_MATRIX_INDEX_ARRAY_TYPE_OES }
    method jsget_GL_MATRIX_PALETTE_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_MATRIX_PALETTE_OES }
    method jsget_GL_MAX_PALETTE_MATRICES_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_MAX_PALETTE_MATRICES_OES }
    method jsget_GL_MAX_VERTEX_UNITS_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_MAX_VERTEX_UNITS_OES }
    method jsget_GL_TEXTURE_CROP_RECT_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_TEXTURE_CROP_RECT_OES }
    method jsget_GL_WEIGHT_ARRAY_BUFFER_BINDING_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_WEIGHT_ARRAY_BUFFER_BINDING_OES }
    method jsget_GL_WEIGHT_ARRAY_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_WEIGHT_ARRAY_OES }
    method jsget_GL_WEIGHT_ARRAY_POINTER_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_WEIGHT_ARRAY_POINTER_OES }
    method jsget_GL_WEIGHT_ARRAY_SIZE_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_WEIGHT_ARRAY_SIZE_OES }
    method jsget_GL_WEIGHT_ARRAY_STRIDE_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_WEIGHT_ARRAY_STRIDE_OES }
    method jsget_GL_WEIGHT_ARRAY_TYPE_OES() is rw { $jci_GL11Ext or javax::microedition::khronos::opengles::GL11Ext_jstatics.jclinit; $jsf_GL11Ext__GL_WEIGHT_ARRAY_TYPE_OES }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


JR.register('javax::microedition::khronos::opengles::GL11Ext', javax::microedition::khronos::opengles::GL11Ext);
JR.register('javax::microedition::khronos::opengles::GL11Ext_jstatics', javax::microedition::khronos::opengles::GL11Ext_jstatics);
#jdeclare: glTexParameterfv_4 glCurrentPaletteMatrixOES_1 glDrawTexfOES_5 glDrawTexfvOES_2 glDrawTexfvOES_1 glDrawTexiOES_5 glDrawTexivOES_2 glDrawTexivOES_1 glDrawTexsOES_5 glDrawTexsvOES_2 glDrawTexsvOES_1 glDrawTexxOES_5 glDrawTexxvOES_2 glDrawTexxvOES_1 glEnable_1 glEnableClientState_1 glLoadPaletteFromModelViewMatrixOES_0 glMatrixIndexPointerOES_4 glMatrixIndexPointerOES_4 glWeightPointerOES_4 glWeightPointerOES_4

