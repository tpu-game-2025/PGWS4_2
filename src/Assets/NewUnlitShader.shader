Shader "Unlit/NewUnlitShader"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass
        {
            ZTest Greater
            Cull Front

            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            // make fog work
            #pragma multi_compile_fog

            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;

                //float3 normal : NORMAL; //法線の可視化
            };

            struct v2f
            {
                float2 uv : TEXCOORD0;
                UNITY_FOG_COORDS(1)
                float4 vertex : SV_POSITION;

                //float3 normal : NORMAL; //法線の可視化
                float3 pos : TEXCOORD1; //位置によるグラデーション
            };

            sampler2D _MainTex;
            float4 _MainTex_ST;

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = TRANSFORM_TEX(v.uv, _MainTex);

                //o.normal = v.normal.xyz; //法線の可視化
                o.pos = v.vertex.xyz; //位置によるグラデーション

                UNITY_TRANSFER_FOG(o,o.vertex);
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                // sample the texture
                //fixed4 col = lerp(fixed4(1,1,1,1), fixed4(0,0,0,1), i.normal.x*0.5+0.5); //法線によるグラデーション
                //fixed4 col = fixed4(i.normal.xyz * 0.5 + 0.5, 1); //法線の可視化
                fixed4 col = fixed4(i.pos.xyz, 1); //位置によるグラデーション
                //fixed4 col = fixed4(1, 1, 0, 1); //単色
                //fixed4 col = tex2D(_MainTex, i.uv); //テクスチャの表示

                // apply fog
                UNITY_APPLY_FOG(i.fogCoord, col);
                return col;
            }
            ENDCG
        }
    }
}
