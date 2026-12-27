#include "/lib/settings.glsl"

in flat int water;
in vec2 texcoord;

in float overdrawCull;
in vec4 gcolor;

uniform sampler2D gtexture;
//////////////////////////////VOID MAIN//////////////////////////////
//////////////////////////////VOID MAIN//////////////////////////////
//////////////////////////////VOID MAIN//////////////////////////////
//////////////////////////////VOID MAIN//////////////////////////////
//////////////////////////////VOID MAIN//////////////////////////////

void main() {

    if(water > 0){   
        discard;
        return;
    }
    
    if(overdrawCull < 1.0){   
        discard;
        return;
    }
    
    #ifdef DISTANT_HORIZONS_TEXTURES
        if (dh_hasTexture()) {
            // Sampling the DH atlas also discards cutout model texels.
            vec4 tile = dh_sampleTexture();
            vec3 texturedColor = clamp(gcolor.rgb * tile.rgb * 2.0, 0.0, 1.0);
            gl_FragData[0] = vec4(mix(gcolor.rgb, texturedColor, tile.a), gcolor.a);
            return;
        }
    #endif

	gl_FragData[0] = texture(gtexture, texcoord.xy)*gcolor;
}
