// IL code: VSEssentials
.class public auto ansi beforefieldinit Vintagestory.ServerMods.GenTerra
	extends Vintagestory.ServerMods.ModStdWorldGen
{
	// Nested Types
	.class nested private sequential ansi sealed beforefieldinit ThreadLocalTempData
		extends [System.Runtime]System.ValueType
	{
		// Fields
		.field public float64[] LerpedAmplitudes
		.field public float64[] LerpedThresholds
		.field public float32[] landformWeights
		.field public bool[] LocalLayerFullySolid
		.field public bool[] LocalLayerFullyEmpty
		.field public int32[] LandformNzIndices
		.field public float32[] LandformNzWeights

	} // end of class ThreadLocalTempData

	.class nested private sequential ansi sealed beforefieldinit WeightedTaper
		extends [System.Runtime]System.ValueType
	{
		// Fields
		.field public float32 TerrainYPos
		.field public float32 Weight

	} // end of class WeightedTaper

	.class nested private sequential ansi sealed beforefieldinit ColumnResult
		extends [System.Runtime]System.ValueType
	{
		// Fields
		.field public class [System.Collections]System.Collections.BitArray ColumnBlockSolidities
		.field public int32 WaterBlockID

	} // end of class ColumnResult

	.class nested private sequential ansi sealed beforefieldinit VectorXZ
		extends [System.Runtime]System.ValueType
	{
		// Fields
		.field public float64 X
		.field public float64 Z

		// Methods
		.method public hidebysig specialname static 
			valuetype Vintagestory.ServerMods.GenTerra/VectorXZ op_Multiply (
				valuetype Vintagestory.ServerMods.GenTerra/VectorXZ a,
				float64 b
			) cil managed 
		{
			// Method begins at RVA 0xae090
			// Header size: 12
			// Code size: 40 (0x28)
			.maxstack 3
			.locals init (
				[0] valuetype Vintagestory.ServerMods.GenTerra/VectorXZ
			)

			IL_0000: ldloca.s 0
			IL_0002: initobj Vintagestory.ServerMods.GenTerra/VectorXZ
			IL_0008: ldloca.s 0
			IL_000a: ldarg.0
			IL_000b: ldfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::X
			IL_0010: ldarg.1
			IL_0011: mul
			IL_0012: stfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::X
			IL_0017: ldloca.s 0
			IL_0019: ldarg.0
			IL_001a: ldfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::Z
			IL_001f: ldarg.1
			IL_0020: mul
			IL_0021: stfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::Z
			IL_0026: ldloc.0
			IL_0027: ret
		} // end of method VectorXZ::op_Multiply

	} // end of class VectorXZ

	.class nested private auto ansi sealed beforefieldinit '<>c__DisplayClass34_0'
		extends [System.Runtime]System.Object
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public class Vintagestory.ServerMods.GenTerra '<>4__this'
		.field public int32 chunkX
		.field public int32 chunkZ
		.field public class Vintagestory.ServerMods.LerpedWeightedIndex2DMap landLerpMap
		.field public float32 baseX
		.field public float32 chunkPixelBlockStep
		.field public float32 baseZ
		.field public float64[] octNoiseX0
		.field public float64[] octNoiseX1
		.field public float64[] octNoiseX2
		.field public float64[] octNoiseX3
		.field public float64[] octThX0
		.field public float64[] octThX1
		.field public float64[] octThX2
		.field public float64[] octThX3
		.field public int32 upheavalMapUpLeft
		.field public int32 upheavalMapUpRight
		.field public int32 upheavalMapBotLeft
		.field public int32 upheavalMapBotRight
		.field public int32 oceanUpLeft
		.field public int32 oceanUpRight
		.field public int32 oceanBotLeft
		.field public int32 oceanBotRight
		.field public float32 oceanicityFac
		.field public float64 verticalNoiseRelativeFrequency
		.field public int32 mapsizeYm2
		.field public float32[][] terrainYThresholds
		.field public int32 taperThreshold
		.field public float64 geoUpheavalAmplitude
		.field public int32 mapsizeY
		.field public bool requiresChunkBorderSmoothing

		// Methods
		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed 
		{
			// Method begins at RVA 0xae0c4
			// Header size: 1
			// Code size: 7 (0x7)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [System.Runtime]System.Object::.ctor()
			IL_0006: ret
		} // end of method '<>c__DisplayClass34_0'::.ctor

		.method assembly hidebysig 
			instance valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData '<generate>b__0' () cil managed 
		{
			// Method begins at RVA 0xae0cc
			// Header size: 1
			// Code size: 41 (0x29)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
			IL_0006: ldfld class [System.Threading]System.Threading.ThreadLocal`1<valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData> Vintagestory.ServerMods.GenTerra::tempDataThreadLocal
			IL_000b: callvirt instance !0 class [System.Threading]System.Threading.ThreadLocal`1<valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData>::get_Value()
			IL_0010: dup
			IL_0011: ldfld bool[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LocalLayerFullySolid
			IL_0016: ldc.i4.1
			IL_0017: call void [System.Runtime]System.Array::Fill<bool>(!!0[], !!0)
			IL_001c: dup
			IL_001d: ldfld bool[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LocalLayerFullyEmpty
			IL_0022: ldc.i4.1
			IL_0023: call void [System.Runtime]System.Array::Fill<bool>(!!0[], !!0)
			IL_0028: ret
		} // end of method '<>c__DisplayClass34_0'::'<generate>b__0'

		.method assembly hidebysig 
			instance valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData '<generate>b__1' (
				int32 chunkIndex2d,
				class [System.Threading.Tasks.Parallel]System.Threading.Tasks.ParallelLoopState loop,
				valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData data
			) cil managed 
		{
			.custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = (
				01 00 01 00 00
			)
			// Method begins at RVA 0xae0f8
			// Header size: 12
			// Code size: 1283 (0x503)
			.maxstack 8
			.locals init (
				[0] int32,
				[1] int32,
				[2] int32,
				[3] int32,
				[4] float32,
				[5] float32,
				[6] class [System.Collections]System.Collections.BitArray,
				[7] float64[],
				[8] float64[],
				[9] int32[],
				[10] float32[],
				[11] float32[],
				[12] valuetype Vintagestory.ServerMods.GenTerra/VectorXZ,
				[13] valuetype Vintagestory.ServerMods.GenTerra/VectorXZ,
				[14] float32,
				[15] float32,
				[16] valuetype Vintagestory.ServerMods.GenTerra/VectorXZ,
				[17] float32,
				[18] valuetype [VintagestoryAPI]Vintagestory.API.MathTools.NewNormalizedSimplexFractalNoise/ColumnNoise,
				[19] float64,
				[20] float64,
				[21] valuetype Vintagestory.ServerMods.GenTerra/WeightedTaper,
				[22] int32,
				[23] float32,
				[24] int32,
				[25] int32,
				[26] float32,
				[27] int32,
				[28] int32,
				[29] float64,
				[30] int32,
				[31] float64,
				[32] float32,
				[33] float64,
				[34] float64
			)

			IL_0000: ldarg.1
			IL_0001: ldc.i4.s 32
			IL_0003: rem
			IL_0004: stloc.0
			IL_0005: ldarg.1
			IL_0006: ldc.i4.s 32
			IL_0008: div
			IL_0009: stloc.1
			IL_000a: ldarg.0
			IL_000b: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkX
			IL_0010: ldc.i4.s 32
			IL_0012: mul
			IL_0013: ldloc.0
			IL_0014: add
			IL_0015: stloc.2
			IL_0016: ldarg.0
			IL_0017: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkZ
			IL_001c: ldc.i4.s 32
			IL_001e: mul
			IL_001f: ldloc.1
			IL_0020: add
			IL_0021: stloc.3
			IL_0022: ldloc.0
			IL_0023: conv.r4
			IL_0024: ldc.r4 0.03125
			IL_0029: mul
			IL_002a: stloc.s 4
			IL_002c: ldloc.1
			IL_002d: conv.r4
			IL_002e: ldc.r4 0.03125
			IL_0033: mul
			IL_0034: stloc.s 5
			IL_0036: ldarg.0
			IL_0037: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
			IL_003c: ldfld valuetype Vintagestory.ServerMods.GenTerra/ColumnResult[] Vintagestory.ServerMods.GenTerra::columnResults
			IL_0041: ldarg.1
			IL_0042: ldelema Vintagestory.ServerMods.GenTerra/ColumnResult
			IL_0047: ldfld class [System.Collections]System.Collections.BitArray Vintagestory.ServerMods.GenTerra/ColumnResult::ColumnBlockSolidities
			IL_004c: stloc.s 6
			IL_004e: ldloc.s 6
			IL_0050: ldc.i4.0
			IL_0051: callvirt instance void [System.Collections]System.Collections.BitArray::SetAll(bool)
			IL_0056: ldarg.3
			IL_0057: ldfld float64[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LerpedAmplitudes
			IL_005c: stloc.s 7
			IL_005e: ldarg.3
			IL_005f: ldfld float64[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LerpedThresholds
			IL_0064: stloc.s 8
			IL_0066: ldarg.3
			IL_0067: ldfld int32[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LandformNzIndices
			IL_006c: stloc.s 9
			IL_006e: ldarg.3
			IL_006f: ldfld float32[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LandformNzWeights
			IL_0074: stloc.s 10
			IL_0076: ldarg.3
			IL_0077: ldfld float32[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::landformWeights
			IL_007c: stloc.s 11
			IL_007e: ldarg.0
			IL_007f: ldfld class Vintagestory.ServerMods.LerpedWeightedIndex2DMap Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::landLerpMap
			IL_0084: ldarg.0
			IL_0085: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseX
			IL_008a: ldloc.0
			IL_008b: conv.r4
			IL_008c: ldarg.0
			IL_008d: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkPixelBlockStep
			IL_0092: mul
			IL_0093: add
			IL_0094: ldarg.0
			IL_0095: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseZ
			IL_009a: ldloc.1
			IL_009b: conv.r4
			IL_009c: ldarg.0
			IL_009d: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkPixelBlockStep
			IL_00a2: mul
			IL_00a3: add
			IL_00a4: ldloc.s 11
			IL_00a6: callvirt instance float32[] Vintagestory.ServerMods.LerpedWeightedIndex2DMap::WeightsAt(float32, float32, float32[])
			IL_00ab: pop
			IL_00ac: ldc.i4.0
			IL_00ad: stloc.s 24
			IL_00af: br.s IL_011f
			// loop start (head: IL_011f)
				IL_00b1: ldloc.s 7
				IL_00b3: ldloc.s 24
				IL_00b5: ldarg.0
				IL_00b6: ldfld float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octNoiseX0
				IL_00bb: ldloc.s 24
				IL_00bd: ldelem.r8
				IL_00be: ldarg.0
				IL_00bf: ldfld float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octNoiseX1
				IL_00c4: ldloc.s 24
				IL_00c6: ldelem.r8
				IL_00c7: ldarg.0
				IL_00c8: ldfld float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octNoiseX2
				IL_00cd: ldloc.s 24
				IL_00cf: ldelem.r8
				IL_00d0: ldarg.0
				IL_00d1: ldfld float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octNoiseX3
				IL_00d6: ldloc.s 24
				IL_00d8: ldelem.r8
				IL_00d9: ldloc.s 4
				IL_00db: conv.r8
				IL_00dc: ldloc.s 5
				IL_00de: conv.r8
				IL_00df: call float64 [VintagestoryAPI]Vintagestory.API.MathTools.GameMath::BiLerp(float64, float64, float64, float64, float64, float64)
				IL_00e4: stelem.r8
				IL_00e5: ldloc.s 8
				IL_00e7: ldloc.s 24
				IL_00e9: ldarg.0
				IL_00ea: ldfld float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octThX0
				IL_00ef: ldloc.s 24
				IL_00f1: ldelem.r8
				IL_00f2: ldarg.0
				IL_00f3: ldfld float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octThX1
				IL_00f8: ldloc.s 24
				IL_00fa: ldelem.r8
				IL_00fb: ldarg.0
				IL_00fc: ldfld float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octThX2
				IL_0101: ldloc.s 24
				IL_0103: ldelem.r8
				IL_0104: ldarg.0
				IL_0105: ldfld float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octThX3
				IL_010a: ldloc.s 24
				IL_010c: ldelem.r8
				IL_010d: ldloc.s 4
				IL_010f: conv.r8
				IL_0110: ldloc.s 5
				IL_0112: conv.r8
				IL_0113: call float64 [VintagestoryAPI]Vintagestory.API.MathTools.GameMath::BiLerp(float64, float64, float64, float64, float64, float64)
				IL_0118: stelem.r8
				IL_0119: ldloc.s 24
				IL_011b: ldc.i4.1
				IL_011c: add
				IL_011d: stloc.s 24

				IL_011f: ldloc.s 24
				IL_0121: ldloc.s 7
				IL_0123: ldlen
				IL_0124: conv.i4
				IL_0125: blt.s IL_00b1
			// end loop

			IL_0127: ldarg.0
			IL_0128: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
			IL_012d: ldloc.2
			IL_012e: conv.r8
			IL_012f: ldloc.3
			IL_0130: conv.r8
			IL_0131: call instance valuetype Vintagestory.ServerMods.GenTerra/VectorXZ Vintagestory.ServerMods.GenTerra::NewDistortionNoise(float64, float64)
			IL_0136: stloc.s 12
			IL_0138: ldarg.0
			IL_0139: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
			IL_013e: ldloc.s 12
			IL_0140: ldc.r8 4
			IL_0149: call valuetype Vintagestory.ServerMods.GenTerra/VectorXZ Vintagestory.ServerMods.GenTerra/VectorXZ::op_Multiply(valuetype Vintagestory.ServerMods.GenTerra/VectorXZ, float64)
			IL_014e: ldc.r8 40
			IL_0157: ldc.r8 763.6753236814714
			IL_0160: call instance valuetype Vintagestory.ServerMods.GenTerra/VectorXZ Vintagestory.ServerMods.GenTerra::ApplyIsotropicDistortionThreshold(valuetype Vintagestory.ServerMods.GenTerra/VectorXZ, float64, float64)
			IL_0165: stloc.s 13
			IL_0167: ldarg.0
			IL_0168: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapUpLeft
			IL_016d: conv.r4
			IL_016e: ldarg.0
			IL_016f: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapUpRight
			IL_0174: conv.r4
			IL_0175: ldarg.0
			IL_0176: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapBotLeft
			IL_017b: conv.r4
			IL_017c: ldarg.0
			IL_017d: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapBotRight
			IL_0182: conv.r4
			IL_0183: ldloc.s 4
			IL_0185: ldloc.s 5
			IL_0187: call float32 [VintagestoryAPI]Vintagestory.API.MathTools.GameMath::BiLerp(float32, float32, float32, float32, float32, float32)
			IL_018c: stloc.s 14
			IL_018e: ldarg.0
			IL_018f: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanUpLeft
			IL_0194: conv.r4
			IL_0195: ldarg.0
			IL_0196: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanUpRight
			IL_019b: conv.r4
			IL_019c: ldarg.0
			IL_019d: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanBotLeft
			IL_01a2: conv.r4
			IL_01a3: ldarg.0
			IL_01a4: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanBotRight
			IL_01a9: conv.r4
			IL_01aa: ldloc.s 4
			IL_01ac: ldloc.s 5
			IL_01ae: call float32 [VintagestoryAPI]Vintagestory.API.MathTools.GameMath::BiLerp(float32, float32, float32, float32, float32, float32)
			IL_01b3: ldarg.0
			IL_01b4: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanicityFac
			IL_01b9: mul
			IL_01ba: stloc.s 15
			IL_01bc: ldarg.0
			IL_01bd: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
			IL_01c2: ldloc.s 12
			IL_01c4: ldc.r8 10
			IL_01cd: call valuetype Vintagestory.ServerMods.GenTerra/VectorXZ Vintagestory.ServerMods.GenTerra/VectorXZ::op_Multiply(valuetype Vintagestory.ServerMods.GenTerra/VectorXZ, float64)
			IL_01d2: ldc.r8 10
			IL_01db: ldc.r8 1909.1883092036783
			IL_01e4: call instance valuetype Vintagestory.ServerMods.GenTerra/VectorXZ Vintagestory.ServerMods.GenTerra::ApplyIsotropicDistortionThreshold(valuetype Vintagestory.ServerMods.GenTerra/VectorXZ, float64, float64)
			IL_01e9: stloc.s 16
			IL_01eb: ldloc.s 15
			IL_01ed: ldarg.0
			IL_01ee: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
			IL_01f3: ldloc.s 14
			IL_01f5: ldloc.2
			IL_01f6: conv.r8
			IL_01f7: ldloc.3
			IL_01f8: conv.r8
			IL_01f9: ldloc.s 16
			IL_01fb: call instance float32 Vintagestory.ServerMods.GenTerra::ComputeOceanAndUpheavalDistY(float32, float64, float64, valuetype Vintagestory.ServerMods.GenTerra/VectorXZ)
			IL_0200: add
			IL_0201: stloc.s 17
			IL_0203: ldarg.0
			IL_0204: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
			IL_0209: ldfld valuetype Vintagestory.ServerMods.GenTerra/ColumnResult[] Vintagestory.ServerMods.GenTerra::columnResults
			IL_020e: ldarg.1
			IL_020f: ldelema Vintagestory.ServerMods.GenTerra/ColumnResult
			IL_0214: ldloc.s 15
			IL_0216: ldc.r4 1
			IL_021b: bgt.s IL_022f

			IL_021d: ldarg.0
			IL_021e: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
			IL_0223: ldfld class Vintagestory.ServerMods.NoObf.GlobalConfig Vintagestory.ServerMods.ModStdWorldGen::gcfg
			IL_0228: ldfld int32 Vintagestory.ServerMods.NoObf.GlobalConfig::waterBlockId
			IL_022d: br.s IL_023f

			IL_022f: ldarg.0
			IL_0230: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
			IL_0235: ldfld class Vintagestory.ServerMods.NoObf.GlobalConfig Vintagestory.ServerMods.ModStdWorldGen::gcfg
			IL_023a: ldfld int32 Vintagestory.ServerMods.NoObf.GlobalConfig::saltWaterBlockId

			IL_023f: stfld int32 Vintagestory.ServerMods.GenTerra/ColumnResult::WaterBlockID
			IL_0244: ldarg.0
			IL_0245: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
			IL_024a: ldfld class [VintagestoryAPI]Vintagestory.API.MathTools.NewNormalizedSimplexFractalNoise Vintagestory.ServerMods.GenTerra::terrainNoise
			IL_024f: ldarg.0
			IL_0250: ldfld float64 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::verticalNoiseRelativeFrequency
			IL_0255: ldloc.s 7
			IL_0257: ldloc.s 8
			IL_0259: ldloc.2
			IL_025a: conv.r8
			IL_025b: ldloc.s 13
			IL_025d: ldfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::X
			IL_0262: add
			IL_0263: ldloc.3
			IL_0264: conv.r8
			IL_0265: ldloc.s 13
			IL_0267: ldfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::Z
			IL_026c: add
			IL_026d: callvirt instance valuetype [VintagestoryAPI]Vintagestory.API.MathTools.NewNormalizedSimplexFractalNoise/ColumnNoise [VintagestoryAPI]Vintagestory.API.MathTools.NewNormalizedSimplexFractalNoise::ForColumn(float64, float64[], float64[], float64, float64)
			IL_0272: stloc.s 18
			IL_0274: ldloca.s 18
			IL_0276: call instance float64 [VintagestoryAPI]Vintagestory.API.MathTools.NewNormalizedSimplexFractalNoise/ColumnNoise::get_BoundMin()
			IL_027b: stloc.s 19
			IL_027d: ldloca.s 18
			IL_027f: call instance float64 [VintagestoryAPI]Vintagestory.API.MathTools.NewNormalizedSimplexFractalNoise/ColumnNoise::get_BoundMax()
			IL_0284: stloc.s 20
			IL_0286: ldarg.0
			IL_0287: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
			IL_028c: ldfld valuetype Vintagestory.ServerMods.GenTerra/WeightedTaper[] Vintagestory.ServerMods.GenTerra::taperMap
			IL_0291: ldarg.1
			IL_0292: ldelem Vintagestory.ServerMods.GenTerra/WeightedTaper
			IL_0297: stloc.s 21
			IL_0299: ldc.i4.0
			IL_029a: stloc.s 22
			IL_029c: ldc.i4.0
			IL_029d: stloc.s 25
			IL_029f: br.s IL_02cb
			// loop start (head: IL_02cb)
				IL_02a1: ldloc.s 11
				IL_02a3: ldloc.s 25
				IL_02a5: ldelem.r4
				IL_02a6: stloc.s 26
				IL_02a8: ldloc.s 26
				IL_02aa: ldc.r4 0.0
				IL_02af: beq.s IL_02c5

				IL_02b1: ldloc.s 9
				IL_02b3: ldloc.s 22
				IL_02b5: ldloc.s 25
				IL_02b7: stelem.i4
				IL_02b8: ldloc.s 10
				IL_02ba: ldloc.s 22
				IL_02bc: ldloc.s 26
				IL_02be: stelem.r4
				IL_02bf: ldloc.s 22
				IL_02c1: ldc.i4.1
				IL_02c2: add
				IL_02c3: stloc.s 22

				IL_02c5: ldloc.s 25
				IL_02c7: ldc.i4.1
				IL_02c8: add
				IL_02c9: stloc.s 25

				IL_02cb: ldloc.s 25
				IL_02cd: ldloc.s 11
				IL_02cf: ldlen
				IL_02d0: conv.i4
				IL_02d1: blt.s IL_02a1
			// end loop

			IL_02d3: ldloc.s 17
			IL_02d5: ldloc.s 17
			IL_02d7: conv.r8
			IL_02d8: call float64 [System.Runtime]System.Math::Floor(float64)
			IL_02dd: conv.i4
			IL_02de: conv.r4
			IL_02df: sub
			IL_02e0: stloc.s 23
			IL_02e2: ldc.i4.1
			IL_02e3: stloc.s 27
			IL_02e5: br IL_04f4
			// loop start (head: IL_04f4)
				IL_02ea: ldarg.0
				IL_02eb: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
				IL_02f0: ldloc.s 27
				IL_02f2: conv.r4
				IL_02f3: ldloc.s 17
				IL_02f5: add
				IL_02f6: ldarg.0
				IL_02f7: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::mapsizeYm2
				IL_02fc: ldloca.s 28
				IL_02fe: call instance void Vintagestory.ServerMods.GenTerra::StartSampleDisplacedYThreshold(float32, int32, int32&)
				IL_0303: ldc.r8 0.0
				IL_030c: stloc.s 29
				IL_030e: ldc.i4.0
				IL_030f: stloc.s 30
				IL_0311: br.s IL_0340
				// loop start (head: IL_0340)
					IL_0313: ldloc.s 29
					IL_0315: ldloc.s 10
					IL_0317: ldloc.s 30
					IL_0319: ldelem.r4
					IL_031a: ldarg.0
					IL_031b: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
					IL_0320: ldloc.s 28
					IL_0322: ldloc.s 23
					IL_0324: ldarg.0
					IL_0325: ldfld float32[][] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::terrainYThresholds
					IL_032a: ldloc.s 9
					IL_032c: ldloc.s 30
					IL_032e: ldelem.i4
					IL_032f: ldelem.ref
					IL_0330: call instance float32 Vintagestory.ServerMods.GenTerra::ContinueSampleDisplacedYThreshold(int32, float32, float32[])
					IL_0335: mul
					IL_0336: conv.r8
					IL_0337: add
					IL_0338: stloc.s 29
					IL_033a: ldloc.s 30
					IL_033c: ldc.i4.1
					IL_033d: add
					IL_033e: stloc.s 30

					IL_0340: ldloc.s 30
					IL_0342: ldloc.s 22
					IL_0344: blt.s IL_0313
				// end loop

				IL_0346: ldarg.0
				IL_0347: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
				IL_034c: ldloc.s 27
				IL_034e: conv.r8
				IL_034f: ldloc.s 17
				IL_0351: conv.r8
				IL_0352: ldarg.0
				IL_0353: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::taperThreshold
				IL_0358: conv.r8
				IL_0359: ldarg.0
				IL_035a: ldfld float64 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::geoUpheavalAmplitude
				IL_035f: ldarg.0
				IL_0360: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::mapsizeY
				IL_0365: conv.r8
				IL_0366: ldloca.s 29
				IL_0368: call instance void Vintagestory.ServerMods.GenTerra::ComputeGeoUpheavalTaper(float64, float64, float64, float64, float64, float64&)
				IL_036d: ldarg.0
				IL_036e: ldfld bool Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::requiresChunkBorderSmoothing
				IL_0373: brfalse IL_0462

				IL_0378: ldloc.s 27
				IL_037a: conv.r4
				IL_037b: ldloc.s 21
				IL_037d: ldfld float32 Vintagestory.ServerMods.GenTerra/WeightedTaper::TerrainYPos
				IL_0382: bgt.s IL_0387

				IL_0384: ldc.i4.m1
				IL_0385: br.s IL_0388

				IL_0387: ldc.i4.1

				IL_0388: conv.r8
				IL_0389: stloc.s 31
				IL_038b: ldloc.s 27
				IL_038d: conv.r4
				IL_038e: ldloc.s 21
				IL_0390: ldfld float32 Vintagestory.ServerMods.GenTerra/WeightedTaper::TerrainYPos
				IL_0395: sub
				IL_0396: call float32 [System.Runtime]System.Math::Abs(float32)
				IL_039b: stloc.s 32
				IL_039d: ldloc.s 32
				IL_039f: ldc.r4 10
				IL_03a4: bgt.s IL_040f

				IL_03a6: ldarg.0
				IL_03a7: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
				IL_03ac: ldfld class [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise Vintagestory.ServerMods.GenTerra::distort2dx
				IL_03b1: ldarg.0
				IL_03b2: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkX
				IL_03b7: ldc.i4.s 32
				IL_03b9: mul
				IL_03ba: ldloc.0
				IL_03bb: add
				IL_03bc: neg
				IL_03bd: conv.r8
				IL_03be: ldc.r8 10
				IL_03c7: div
				IL_03c8: ldloc.s 27
				IL_03ca: conv.r8
				IL_03cb: ldc.r8 10
				IL_03d4: div
				IL_03d5: ldarg.0
				IL_03d6: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkZ
				IL_03db: ldc.i4.s 32
				IL_03dd: mul
				IL_03de: ldloc.1
				IL_03df: add
				IL_03e0: neg
				IL_03e1: conv.r8
				IL_03e2: ldc.r8 10
				IL_03eb: div
				IL_03ec: callvirt instance float64 [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise::Noise(float64, float64, float64)
				IL_03f1: ldc.r8 1
				IL_03fa: ldloc.s 32
				IL_03fc: conv.r8
				IL_03fd: ldc.r8 2
				IL_0406: div
				IL_0407: call float64 [System.Runtime]System.Math::Max(float64, float64)
				IL_040c: div
				IL_040d: br.s IL_0418

				IL_040f: ldc.r8 0.0

				IL_0418: stloc.s 33
				IL_041a: ldloc.s 33
				IL_041c: ldc.r4 2
				IL_0421: ldc.r4 1
				IL_0426: ldloc.s 21
				IL_0428: ldfld float32 Vintagestory.ServerMods.GenTerra/WeightedTaper::Weight
				IL_042d: sub
				IL_042e: mul
				IL_042f: ldc.r4 0.0
				IL_0434: ldc.r4 1
				IL_0439: call float32 [VintagestoryAPI]Vintagestory.API.MathTools.GameMath::Clamp(float32, float32, float32)
				IL_043e: conv.r8
				IL_043f: ldc.r8 0.1
				IL_0448: mul
				IL_0449: mul
				IL_044a: stloc.s 33
				IL_044c: ldloc.s 29
				IL_044e: ldloc.s 31
				IL_0450: ldloc.s 33
				IL_0452: add
				IL_0453: ldloc.s 21
				IL_0455: ldfld float32 Vintagestory.ServerMods.GenTerra/WeightedTaper::Weight
				IL_045a: conv.r8
				IL_045b: call float64 [VintagestoryAPI]Vintagestory.API.MathTools.GameMath::Lerp(float64, float64, float64)
				IL_0460: stloc.s 29

				IL_0462: ldloc.s 29
				IL_0464: ldloc.s 19
				IL_0466: bgt.un.s IL_047e

				IL_0468: ldloc.s 6
				IL_046a: ldloc.s 27
				IL_046c: ldc.i4.1
				IL_046d: callvirt instance void [System.Collections]System.Collections.BitArray::set_Item(int32, bool)
				IL_0472: ldarg.3
				IL_0473: ldfld bool[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LocalLayerFullyEmpty
				IL_0478: ldloc.s 27
				IL_047a: ldc.i4.0
				IL_047b: stelem.i1
				IL_047c: br.s IL_04ee

				IL_047e: ldloc.s 29
				IL_0480: ldloc.s 20
				IL_0482: blt.s IL_04a9

				IL_0484: ldarg.3
				IL_0485: ldfld bool[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LocalLayerFullySolid
				IL_048a: ldloc.s 27
				IL_048c: ldc.i4.0
				IL_048d: stelem.i1
				IL_048e: ldarg.3
				IL_048f: ldfld bool[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LocalLayerFullySolid
				IL_0494: ldc.i4.0
				IL_0495: ldloc.s 27
				IL_0497: ldc.i4.1
				IL_0498: add
				IL_0499: ldarg.0
				IL_049a: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::mapsizeYm2
				IL_049f: ldloc.s 27
				IL_04a1: sub
				IL_04a2: call void [System.Runtime]System.Array::Fill<bool>(!!0[], !!0, int32, int32)
				IL_04a7: br.s IL_0501

				IL_04a9: ldloc.s 29
				IL_04ab: call float64 [VintagestoryAPI]Vintagestory.API.MathTools.NormalizedSimplexNoise::NoiseValueCurveInverse(float64)
				IL_04b0: neg
				IL_04b1: stloc.s 34
				IL_04b3: ldloca.s 18
				IL_04b5: ldloc.s 27
				IL_04b7: conv.r8
				IL_04b8: ldloc.s 34
				IL_04ba: call instance float64 [VintagestoryAPI]Vintagestory.API.MathTools.NewNormalizedSimplexFractalNoise/ColumnNoise::NoiseSign(float64, float64)
				IL_04bf: stloc.s 34
				IL_04c1: ldloc.s 34
				IL_04c3: ldc.r8 0.0
				IL_04cc: ble.un.s IL_04e4

				IL_04ce: ldloc.s 6
				IL_04d0: ldloc.s 27
				IL_04d2: ldc.i4.1
				IL_04d3: callvirt instance void [System.Collections]System.Collections.BitArray::set_Item(int32, bool)
				IL_04d8: ldarg.3
				IL_04d9: ldfld bool[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LocalLayerFullyEmpty
				IL_04de: ldloc.s 27
				IL_04e0: ldc.i4.0
				IL_04e1: stelem.i1
				IL_04e2: br.s IL_04ee

				IL_04e4: ldarg.3
				IL_04e5: ldfld bool[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LocalLayerFullySolid
				IL_04ea: ldloc.s 27
				IL_04ec: ldc.i4.0
				IL_04ed: stelem.i1

				IL_04ee: ldloc.s 27
				IL_04f0: ldc.i4.1
				IL_04f1: add
				IL_04f2: stloc.s 27

				IL_04f4: ldloc.s 27
				IL_04f6: ldarg.0
				IL_04f7: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::mapsizeYm2
				IL_04fc: ble IL_02ea
			// end loop

			IL_0501: ldarg.3
			IL_0502: ret
		} // end of method '<>c__DisplayClass34_0'::'<generate>b__1'

		.method assembly hidebysig 
			instance void '<generate>b__2' (
				valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData data
			) cil managed 
		{
			// Method begins at RVA 0xae608
			// Header size: 12
			// Code size: 73 (0x49)
			.maxstack 3
			.locals init (
				[0] int32
			)

			IL_0000: ldc.i4.0
			IL_0001: stloc.0
			IL_0002: br.s IL_0038
			// loop start (head: IL_0038)
				IL_0004: ldarg.1
				IL_0005: ldfld bool[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LocalLayerFullySolid
				IL_000a: ldloc.0
				IL_000b: ldelem.u1
				IL_000c: brtrue.s IL_001c

				IL_000e: ldarg.0
				IL_000f: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
				IL_0014: ldfld bool[] Vintagestory.ServerMods.GenTerra::layerFullySolid
				IL_0019: ldloc.0
				IL_001a: ldc.i4.0
				IL_001b: stelem.i1

				IL_001c: ldarg.1
				IL_001d: ldfld bool[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LocalLayerFullyEmpty
				IL_0022: ldloc.0
				IL_0023: ldelem.u1
				IL_0024: brtrue.s IL_0034

				IL_0026: ldarg.0
				IL_0027: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
				IL_002c: ldfld bool[] Vintagestory.ServerMods.GenTerra::layerFullyEmpty
				IL_0031: ldloc.0
				IL_0032: ldc.i4.0
				IL_0033: stelem.i1

				IL_0034: ldloc.0
				IL_0035: ldc.i4.1
				IL_0036: add
				IL_0037: stloc.0

				IL_0038: ldloc.0
				IL_0039: ldarg.0
				IL_003a: ldfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
				IL_003f: ldfld bool[] Vintagestory.ServerMods.GenTerra::layerFullySolid
				IL_0044: ldlen
				IL_0045: conv.i4
				IL_0046: blt.s IL_0004
			// end loop

			IL_0048: ret
		} // end of method '<>c__DisplayClass34_0'::'<generate>b__2'

	} // end of class <>c__DisplayClass34_0


	// Fields
	.field private class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI api
	.field private static literal float64 terrainDistortionMultiplier = float64(4)
	.field private static literal float64 terrainDistortionThreshold = float64(40)
	.field private static literal float64 geoDistortionMultiplier = float64(10)
	.field private static literal float64 geoDistortionThreshold = float64(10)
	.field private static literal float64 maxDistortionAmount = float64(190.91883092036784)
	.field private int32 maxThreads
	.field private class Vintagestory.ServerMods.NoObf.LandformsWorldProperty landforms
	.field private float32[][] terrainYThresholds
	.field private class [System.Collections]System.Collections.Generic.Dictionary`2<int32, class Vintagestory.ServerMods.LerpedWeightedIndex2DMap> LandformMapByRegion
	.field private int32 regionMapSize
	.field private float32 noiseScale
	.field private int32 terrainGenOctaves
	.field private class [VintagestoryAPI]Vintagestory.API.MathTools.NewNormalizedSimplexFractalNoise terrainNoise
	.field private class [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise distort2dx
	.field private class [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise distort2dz
	.field private class [VintagestoryAPI]Vintagestory.API.MathTools.NormalizedSimplexNoise geoUpheavalNoise
	.field private valuetype Vintagestory.ServerMods.GenTerra/WeightedTaper[] taperMap
	.field private class [System.Threading]System.Threading.ThreadLocal`1<valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData> tempDataThreadLocal
	.field private valuetype Vintagestory.ServerMods.GenTerra/ColumnResult[] columnResults
	.field private bool[] layerFullySolid
	.field private bool[] layerFullyEmpty
	.field private int32[] borderIndicesByCardinal

	// Methods
	.method public hidebysig virtual 
		instance bool ShouldLoad (
			valuetype [VintagestoryAPI]Vintagestory.API.Common.EnumAppSide side
		) cil managed 
	{
		// Method begins at RVA 0x131a9
		// Header size: 1
		// Code size: 5 (0x5)
		.maxstack 8

		IL_0000: ldarg.1
		IL_0001: ldc.i4.1
		IL_0002: ceq
		IL_0004: ret
	} // end of method GenTerra::ShouldLoad

	.method public hidebysig virtual 
		instance float64 ExecuteOrder () cil managed 
	{
		// Method begins at RVA 0x131af
		// Header size: 1
		// Code size: 10 (0xa)
		.maxstack 8

		IL_0000: ldc.r8 0.0
		IL_0009: ret
	} // end of method GenTerra::ExecuteOrder

	.method public hidebysig virtual 
		instance void AssetsFinalize (
			class [VintagestoryAPI]Vintagestory.API.Common.ICoreAPI coreApi
		) cil managed 
	{
		// Method begins at RVA 0x131bc
		// Header size: 12
		// Code size: 111 (0x6f)
		.maxstack 2

		IL_0000: ldarg.0
		IL_0001: ldarg.1
		IL_0002: castclass [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI
		IL_0007: stfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_000c: ldarg.0
		IL_000d: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0012: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_0017: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.ISaveGame [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_SaveGame()
		IL_001c: callvirt instance string [VintagestoryAPI]Vintagestory.API.Server.ISaveGame::get_WorldType()
		IL_0021: ldstr "standard"
		IL_0026: call bool [System.Runtime]System.String::op_Inequality(string, string)
		IL_002b: brfalse.s IL_002e

		IL_002d: ret

		IL_002e: ldc.r8 0.4313725490196078
		IL_0037: ldarg.0
		IL_0038: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_003d: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_0042: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeY()
		IL_0047: conv.r8
		IL_0048: mul
		IL_0049: conv.i4
		IL_004a: stsfld int32 Vintagestory.ServerMods.TerraGenConfig::seaLevel
		IL_004f: ldarg.0
		IL_0050: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0055: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_005a: ldsfld int32 Vintagestory.ServerMods.TerraGenConfig::seaLevel
		IL_005f: callvirt instance void [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::SetSeaLevel(int32)
		IL_0064: ldsfld int32 Vintagestory.ServerMods.TerraGenConfig::seaLevel
		IL_0069: stsfld int32 [VintagestoryAPI]Vintagestory.API.Common.Climate::Sealevel
		IL_006e: ret
	} // end of method GenTerra::AssetsFinalize

	.method public hidebysig virtual 
		instance void StartServerSide (
			class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI api
		) cil managed 
	{
		// Method begins at RVA 0x13237
		// Header size: 1
		// Code size: 58 (0x3a)
		.maxstack 8

		IL_0000: ldarg.1
		IL_0001: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IServerEventAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_Event()
		IL_0006: ldarg.0
		IL_0007: ldftn instance void Vintagestory.ServerMods.GenTerra::initWorldGen()
		IL_000d: newobj instance void [System.Runtime]System.Action::.ctor(object, native int)
		IL_0012: ldstr "standard"
		IL_0017: callvirt instance void [VintagestoryAPI]Vintagestory.API.Server.IServerEventAPI::InitWorldGenerator(class [System.Runtime]System.Action, string)
		IL_001c: ldarg.1
		IL_001d: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IServerEventAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_Event()
		IL_0022: ldarg.0
		IL_0023: ldftn instance void Vintagestory.ServerMods.GenTerra::OnChunkColumnGen(class [VintagestoryAPI]Vintagestory.API.Server.IChunkColumnGenerateRequest)
		IL_0029: newobj instance void [VintagestoryAPI]Vintagestory.API.Common.ChunkColumnGenerationDelegate::.ctor(object, native int)
		IL_002e: ldc.i4.1
		IL_002f: ldstr "standard"
		IL_0034: callvirt instance void [VintagestoryAPI]Vintagestory.API.Server.IServerEventAPI::ChunkColumnGeneration(class [VintagestoryAPI]Vintagestory.API.Common.ChunkColumnGenerationDelegate, valuetype [VintagestoryAPI]Vintagestory.API.Server.EnumWorldGenPass, string)
		IL_0039: ret
	} // end of method GenTerra::StartServerSide

	.method public hidebysig 
		instance void initWorldGen () cil managed 
	{
		// Method begins at RVA 0x13274
		// Header size: 12
		// Code size: 806 (0x326)
		.maxstack 6
		.locals init (
			[0] int32
		)

		IL_0000: ldarg.0
		IL_0001: ldarg.0
		IL_0002: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0007: call instance void Vintagestory.ServerMods.ModStdWorldGen::LoadGlobalConfig(class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI)
		IL_000c: ldarg.0
		IL_000d: ldfld class [System.Collections]System.Collections.Generic.Dictionary`2<int32, class Vintagestory.ServerMods.LerpedWeightedIndex2DMap> Vintagestory.ServerMods.GenTerra::LandformMapByRegion
		IL_0012: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<int32, class Vintagestory.ServerMods.LerpedWeightedIndex2DMap>::Clear()
		IL_0017: ldarg.0
		IL_0018: call int32 [System.Runtime]System.Environment::get_ProcessorCount()
		IL_001d: ldarg.0
		IL_001e: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0023: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IServerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_Server()
		IL_0028: callvirt instance bool [VintagestoryAPI]Vintagestory.API.Server.IServerAPI::get_IsDedicated()
		IL_002d: brtrue.s IL_0032

		IL_002f: ldc.i4.6
		IL_0030: br.s IL_0033

		IL_0032: ldc.i4.4

		IL_0033: sub
		IL_0034: ldc.i4.1
		IL_0035: ldarg.0
		IL_0036: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_003b: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IServerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_Server()
		IL_0040: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IServerConfig [VintagestoryAPI]Vintagestory.API.Server.IServerAPI::get_Config()
		IL_0045: callvirt instance bool [VintagestoryAPI]Vintagestory.API.Server.IServerConfig::get_HostedMode()
		IL_004a: brtrue.s IL_0050

		IL_004c: ldc.i4.s 10
		IL_004e: br.s IL_0051

		IL_0050: ldc.i4.4

		IL_0051: call int32 [System.Runtime]System.Math::Clamp(int32, int32, int32)
		IL_0056: stfld int32 Vintagestory.ServerMods.GenTerra::maxThreads
		IL_005b: ldarg.0
		IL_005c: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0061: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IServerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_Server()
		IL_0066: callvirt instance bool [VintagestoryAPI]Vintagestory.API.Server.IServerAPI::get_ReducedServerThreads()
		IL_006b: brfalse.s IL_007d

		IL_006d: ldarg.0
		IL_006e: ldfld int32 Vintagestory.ServerMods.GenTerra::maxThreads
		IL_0073: ldc.i4.1
		IL_0074: ble.s IL_007d

		IL_0076: ldarg.0
		IL_0077: ldc.i4.2
		IL_0078: stfld int32 Vintagestory.ServerMods.GenTerra::maxThreads

		IL_007d: ldarg.0
		IL_007e: ldarg.0
		IL_007f: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0084: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_0089: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeX()
		IL_008e: conv.r8
		IL_008f: ldarg.0
		IL_0090: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0095: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_009a: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_RegionSize()
		IL_009f: conv.r8
		IL_00a0: div
		IL_00a1: call float64 [System.Runtime]System.Math::Ceiling(float64)
		IL_00a6: conv.i4
		IL_00a7: stfld int32 Vintagestory.ServerMods.GenTerra::regionMapSize
		IL_00ac: ldarg.0
		IL_00ad: ldc.r4 1
		IL_00b2: ldarg.0
		IL_00b3: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_00b8: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_00bd: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeY()
		IL_00c2: conv.r4
		IL_00c3: ldc.r4 256
		IL_00c8: div
		IL_00c9: call float32 [System.Runtime]System.Math::Max(float32, float32)
		IL_00ce: stfld float32 Vintagestory.ServerMods.GenTerra::noiseScale
		IL_00d3: ldarg.0
		IL_00d4: ldarg.0
		IL_00d5: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_00da: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_00df: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeY()
		IL_00e4: call int32 Vintagestory.ServerMods.TerraGenConfig::GetTerrainOctaveCount(int32)
		IL_00e9: stfld int32 Vintagestory.ServerMods.GenTerra::terrainGenOctaves
		IL_00ee: ldarg.0
		IL_00ef: ldarg.0
		IL_00f0: ldfld int32 Vintagestory.ServerMods.GenTerra::terrainGenOctaves
		IL_00f5: ldc.r8 0.00030618621784789723
		IL_00fe: ldarg.0
		IL_00ff: ldfld float32 Vintagestory.ServerMods.GenTerra::noiseScale
		IL_0104: conv.r8
		IL_0105: div
		IL_0106: ldc.r8 0.9
		IL_010f: ldarg.0
		IL_0110: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0115: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_011a: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_SeedWorldgen()
		IL_011f: conv.i8
		IL_0120: call class [VintagestoryAPI]Vintagestory.API.MathTools.NewNormalizedSimplexFractalNoise [VintagestoryAPI]Vintagestory.API.MathTools.NewNormalizedSimplexFractalNoise::FromDefaultOctaves(int32, float64, float64, int64)
		IL_0125: stfld class [VintagestoryAPI]Vintagestory.API.MathTools.NewNormalizedSimplexFractalNoise Vintagestory.ServerMods.GenTerra::terrainNoise
		IL_012a: ldarg.0
		IL_012b: ldc.i4.4
		IL_012c: newarr [System.Runtime]System.Double
		IL_0131: dup
		IL_0132: ldtoken field valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=32' '<PrivateImplementationDetails>'::'92CBB2BF1D2BBE489E646DC3FD3CC69E73E92993E7DE9DB9254343AFBC8AA6B2'
		IL_0137: call void [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [System.Runtime]System.Array, valuetype [System.Runtime]System.RuntimeFieldHandle)
		IL_013c: ldarg.0
		IL_013d: ldc.i4.4
		IL_013e: newarr [System.Runtime]System.Double
		IL_0143: dup
		IL_0144: ldtoken field valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=32' '<PrivateImplementationDetails>'::'0D43E44A7EFACD2FEED91F2530F4C12EDAC78BE877452FB021F02299E02A2901'
		IL_0149: call void [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [System.Runtime]System.Array, valuetype [System.Runtime]System.RuntimeFieldHandle)
		IL_014e: ldarg.0
		IL_014f: ldfld float32 Vintagestory.ServerMods.GenTerra::noiseScale
		IL_0154: call instance float64[] Vintagestory.ServerMods.GenTerra::scaleAdjustedFreqs(float64[], float32)
		IL_0159: ldarg.0
		IL_015a: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_015f: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IServerWorldAccessor [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_World()
		IL_0164: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IServerWorldAccessor::get_SeedWorldgen()
		IL_0169: ldc.i4 9876
		IL_016e: add
		IL_016f: conv.i8
		IL_0170: newobj instance void [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise::.ctor(float64[], float64[], int64)
		IL_0175: stfld class [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise Vintagestory.ServerMods.GenTerra::distort2dx
		IL_017a: ldarg.0
		IL_017b: ldc.i4.4
		IL_017c: newarr [System.Runtime]System.Double
		IL_0181: dup
		IL_0182: ldtoken field valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=32' '<PrivateImplementationDetails>'::'92CBB2BF1D2BBE489E646DC3FD3CC69E73E92993E7DE9DB9254343AFBC8AA6B2'
		IL_0187: call void [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [System.Runtime]System.Array, valuetype [System.Runtime]System.RuntimeFieldHandle)
		IL_018c: ldarg.0
		IL_018d: ldc.i4.4
		IL_018e: newarr [System.Runtime]System.Double
		IL_0193: dup
		IL_0194: ldtoken field valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=32' '<PrivateImplementationDetails>'::'0D43E44A7EFACD2FEED91F2530F4C12EDAC78BE877452FB021F02299E02A2901'
		IL_0199: call void [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [System.Runtime]System.Array, valuetype [System.Runtime]System.RuntimeFieldHandle)
		IL_019e: ldarg.0
		IL_019f: ldfld float32 Vintagestory.ServerMods.GenTerra::noiseScale
		IL_01a4: call instance float64[] Vintagestory.ServerMods.GenTerra::scaleAdjustedFreqs(float64[], float32)
		IL_01a9: ldarg.0
		IL_01aa: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_01af: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IServerWorldAccessor [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_World()
		IL_01b4: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IServerWorldAccessor::get_SeedWorldgen()
		IL_01b9: ldc.i4 9876
		IL_01be: add
		IL_01bf: ldc.i4.2
		IL_01c0: add
		IL_01c1: conv.i8
		IL_01c2: newobj instance void [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise::.ctor(float64[], float64[], int64)
		IL_01c7: stfld class [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise Vintagestory.ServerMods.GenTerra::distort2dz
		IL_01cc: ldarg.0
		IL_01cd: ldc.i4.6
		IL_01ce: newarr [System.Runtime]System.Double
		IL_01d3: dup
		IL_01d4: ldtoken field valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=48' '<PrivateImplementationDetails>'::B8C6405407B1195E64769B73CC760FB684C81A484472A0AF5CA4ADF592ACB4A7
		IL_01d9: call void [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [System.Runtime]System.Array, valuetype [System.Runtime]System.RuntimeFieldHandle)
		IL_01de: ldarg.0
		IL_01df: ldc.i4.6
		IL_01e0: newarr [System.Runtime]System.Double
		IL_01e5: dup
		IL_01e6: ldtoken field valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=48' '<PrivateImplementationDetails>'::'5C365366E205E9E25EBB1799470C8BC45749A66A45478F3DA64B2CABA6C61A3B'
		IL_01eb: call void [System.Runtime]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [System.Runtime]System.Array, valuetype [System.Runtime]System.RuntimeFieldHandle)
		IL_01f0: ldarg.0
		IL_01f1: ldfld float32 Vintagestory.ServerMods.GenTerra::noiseScale
		IL_01f6: call instance float64[] Vintagestory.ServerMods.GenTerra::scaleAdjustedFreqs(float64[], float32)
		IL_01fb: ldarg.0
		IL_01fc: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0201: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IServerWorldAccessor [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_World()
		IL_0206: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IServerWorldAccessor::get_SeedWorldgen()
		IL_020b: ldc.i4 9876
		IL_0210: add
		IL_0211: ldc.i4.1
		IL_0212: add
		IL_0213: conv.i8
		IL_0214: newobj instance void [VintagestoryAPI]Vintagestory.API.MathTools.NormalizedSimplexNoise::.ctor(float64[], float64[], int64)
		IL_0219: stfld class [VintagestoryAPI]Vintagestory.API.MathTools.NormalizedSimplexNoise Vintagestory.ServerMods.GenTerra::geoUpheavalNoise
		IL_021e: ldarg.0
		IL_021f: ldarg.0
		IL_0220: ldftn instance valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData Vintagestory.ServerMods.GenTerra::'<initWorldGen>b__30_0'()
		IL_0226: newobj instance void class [System.Runtime]System.Func`1<valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData>::.ctor(object, native int)
		IL_022b: newobj instance void class [System.Threading]System.Threading.ThreadLocal`1<valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData>::.ctor(class [System.Runtime]System.Func`1<!0>)
		IL_0230: stfld class [System.Threading]System.Threading.ThreadLocal`1<valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData> Vintagestory.ServerMods.GenTerra::tempDataThreadLocal
		IL_0235: ldarg.0
		IL_0236: ldc.i4 1024
		IL_023b: newarr Vintagestory.ServerMods.GenTerra/ColumnResult
		IL_0240: stfld valuetype Vintagestory.ServerMods.GenTerra/ColumnResult[] Vintagestory.ServerMods.GenTerra::columnResults
		IL_0245: ldarg.0
		IL_0246: ldarg.0
		IL_0247: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_024c: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_0251: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeY()
		IL_0256: newarr [System.Runtime]System.Boolean
		IL_025b: stfld bool[] Vintagestory.ServerMods.GenTerra::layerFullyEmpty
		IL_0260: ldarg.0
		IL_0261: ldarg.0
		IL_0262: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0267: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_026c: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeY()
		IL_0271: newarr [System.Runtime]System.Boolean
		IL_0276: stfld bool[] Vintagestory.ServerMods.GenTerra::layerFullySolid
		IL_027b: ldarg.0
		IL_027c: ldc.i4 1024
		IL_0281: newarr Vintagestory.ServerMods.GenTerra/WeightedTaper
		IL_0286: stfld valuetype Vintagestory.ServerMods.GenTerra/WeightedTaper[] Vintagestory.ServerMods.GenTerra::taperMap
		IL_028b: ldc.i4.0
		IL_028c: stloc.0
		IL_028d: br.s IL_02b9
		// loop start (head: IL_02b9)
			IL_028f: ldarg.0
			IL_0290: ldfld valuetype Vintagestory.ServerMods.GenTerra/ColumnResult[] Vintagestory.ServerMods.GenTerra::columnResults
			IL_0295: ldloc.0
			IL_0296: ldelema Vintagestory.ServerMods.GenTerra/ColumnResult
			IL_029b: ldarg.0
			IL_029c: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
			IL_02a1: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
			IL_02a6: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeY()
			IL_02ab: newobj instance void [System.Collections]System.Collections.BitArray::.ctor(int32)
			IL_02b0: stfld class [System.Collections]System.Collections.BitArray Vintagestory.ServerMods.GenTerra/ColumnResult::ColumnBlockSolidities
			IL_02b5: ldloc.0
			IL_02b6: ldc.i4.1
			IL_02b7: add
			IL_02b8: stloc.0

			IL_02b9: ldloc.0
			IL_02ba: ldc.i4 1024
			IL_02bf: blt.s IL_028f
		// end loop

		IL_02c1: ldarg.0
		IL_02c2: ldc.i4.8
		IL_02c3: newarr [System.Runtime]System.Int32
		IL_02c8: stfld int32[] Vintagestory.ServerMods.GenTerra::borderIndicesByCardinal
		IL_02cd: ldarg.0
		IL_02ce: ldfld int32[] Vintagestory.ServerMods.GenTerra::borderIndicesByCardinal
		IL_02d3: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::NorthEast
		IL_02d8: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_02dd: ldc.i4 992
		IL_02e2: stelem.i4
		IL_02e3: ldarg.0
		IL_02e4: ldfld int32[] Vintagestory.ServerMods.GenTerra::borderIndicesByCardinal
		IL_02e9: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::SouthEast
		IL_02ee: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_02f3: ldc.i4.0
		IL_02f4: stelem.i4
		IL_02f5: ldarg.0
		IL_02f6: ldfld int32[] Vintagestory.ServerMods.GenTerra::borderIndicesByCardinal
		IL_02fb: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::SouthWest
		IL_0300: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_0305: ldc.i4.s 31
		IL_0307: stelem.i4
		IL_0308: ldarg.0
		IL_0309: ldfld int32[] Vintagestory.ServerMods.GenTerra::borderIndicesByCardinal
		IL_030e: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::NorthWest
		IL_0313: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_0318: ldc.i4 1023
		IL_031d: stelem.i4
		IL_031e: ldarg.0
		IL_031f: ldnull
		IL_0320: stfld class Vintagestory.ServerMods.NoObf.LandformsWorldProperty Vintagestory.ServerMods.GenTerra::landforms
		IL_0325: ret
	} // end of method GenTerra::initWorldGen

	.method private hidebysig 
		instance float64[] scaleAdjustedFreqs (
			float64[] vs,
			float32 horizontalScale
		) cil managed 
	{
		// Method begins at RVA 0x135a8
		// Header size: 12
		// Code size: 29 (0x1d)
		.maxstack 3
		.locals init (
			[0] int32
		)

		IL_0000: ldc.i4.0
		IL_0001: stloc.0
		IL_0002: br.s IL_0015
		// loop start (head: IL_0015)
			IL_0004: ldarg.1
			IL_0005: ldloc.0
			IL_0006: ldelema [System.Runtime]System.Double
			IL_000b: dup
			IL_000c: ldind.r8
			IL_000d: ldarg.2
			IL_000e: conv.r8
			IL_000f: div
			IL_0010: stind.r8
			IL_0011: ldloc.0
			IL_0012: ldc.i4.1
			IL_0013: add
			IL_0014: stloc.0

			IL_0015: ldloc.0
			IL_0016: ldarg.1
			IL_0017: ldlen
			IL_0018: conv.i4
			IL_0019: blt.s IL_0004
		// end loop

		IL_001b: ldarg.1
		IL_001c: ret
	} // end of method GenTerra::scaleAdjustedFreqs

	.method private hidebysig 
		instance void OnChunkColumnGen (
			class [VintagestoryAPI]Vintagestory.API.Server.IChunkColumnGenerateRequest 'request'
		) cil managed 
	{
		// Method begins at RVA 0x135d4
		// Header size: 12
		// Code size: 937 (0x3a9)
		.maxstack 6
		.locals init (
			[0] uint16[][],
			[1] int32,
			[2] int32,
			[3] float64,
			[4] float64,
			[5] float32,
			[6] int32,
			[7] uint16[],
			[8] float32,
			[9] float32,
			[10] float32,
			[11] valuetype Vintagestory.ServerMods.GenTerra/WeightedTaper,
			[12] int32
		)

		IL_0000: ldarg.1
		IL_0001: callvirt instance bool [VintagestoryAPI]Vintagestory.API.Server.IChunkColumnGenerateRequest::get_RequiresChunkBorderSmoothing()
		IL_0006: brfalse IL_0327

		IL_000b: ldarg.0
		IL_000c: ldarg.1
		IL_000d: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IChunkColumnGenerateRequest::get_ChunkX()
		IL_0012: ldarg.1
		IL_0013: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IChunkColumnGenerateRequest::get_ChunkZ()
		IL_0018: call instance bool Vintagestory.ServerMods.GenTerra::PreventSmoothing(int32, int32)
		IL_001d: brtrue IL_0327

		IL_0022: ldarg.1
		IL_0023: callvirt instance uint16[][] [VintagestoryAPI]Vintagestory.API.Server.IChunkColumnGenerateRequest::get_NeighbourTerrainHeight()
		IL_0028: stloc.0
		IL_0029: ldloc.0
		IL_002a: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::North
		IL_002f: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_0034: ldelem.ref
		IL_0035: brfalse.s IL_0051

		IL_0037: ldloc.0
		IL_0038: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::NorthEast
		IL_003d: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_0042: ldnull
		IL_0043: stelem.ref
		IL_0044: ldloc.0
		IL_0045: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::NorthWest
		IL_004a: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_004f: ldnull
		IL_0050: stelem.ref

		IL_0051: ldloc.0
		IL_0052: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::East
		IL_0057: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_005c: ldelem.ref
		IL_005d: brfalse.s IL_0079

		IL_005f: ldloc.0
		IL_0060: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::NorthEast
		IL_0065: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_006a: ldnull
		IL_006b: stelem.ref
		IL_006c: ldloc.0
		IL_006d: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::SouthEast
		IL_0072: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_0077: ldnull
		IL_0078: stelem.ref

		IL_0079: ldloc.0
		IL_007a: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::South
		IL_007f: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_0084: ldelem.ref
		IL_0085: brfalse.s IL_00a1

		IL_0087: ldloc.0
		IL_0088: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::SouthWest
		IL_008d: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_0092: ldnull
		IL_0093: stelem.ref
		IL_0094: ldloc.0
		IL_0095: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::SouthEast
		IL_009a: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_009f: ldnull
		IL_00a0: stelem.ref

		IL_00a1: ldloc.0
		IL_00a2: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::West
		IL_00a7: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_00ac: ldelem.ref
		IL_00ad: brfalse.s IL_00c9

		IL_00af: ldloc.0
		IL_00b0: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::SouthWest
		IL_00b5: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_00ba: ldnull
		IL_00bb: stelem.ref
		IL_00bc: ldloc.0
		IL_00bd: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::NorthWest
		IL_00c2: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
		IL_00c7: ldnull
		IL_00c8: stelem.ref

		IL_00c9: ldc.i4.0
		IL_00ca: stloc.1
		IL_00cb: br IL_031f
		// loop start (head: IL_031f)
			IL_00d0: ldarg.0
			IL_00d1: ldfld int32[] Vintagestory.ServerMods.GenTerra::borderIndicesByCardinal
			IL_00d6: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::North
			IL_00db: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
			IL_00e0: ldc.i4 992
			IL_00e5: ldloc.1
			IL_00e6: add
			IL_00e7: stelem.i4
			IL_00e8: ldarg.0
			IL_00e9: ldfld int32[] Vintagestory.ServerMods.GenTerra::borderIndicesByCardinal
			IL_00ee: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::South
			IL_00f3: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
			IL_00f8: ldloc.1
			IL_00f9: stelem.i4
			IL_00fa: ldc.i4.0
			IL_00fb: stloc.2
			IL_00fc: br IL_0313
			// loop start (head: IL_0313)
				IL_0101: ldc.r8 0.0
				IL_010a: stloc.3
				IL_010b: ldc.r8 0.0
				IL_0114: stloc.s 4
				IL_0116: ldc.r4 0.0
				IL_011b: stloc.s 5
				IL_011d: ldarg.0
				IL_011e: ldfld int32[] Vintagestory.ServerMods.GenTerra::borderIndicesByCardinal
				IL_0123: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::East
				IL_0128: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
				IL_012d: ldloc.2
				IL_012e: ldc.i4.s 32
				IL_0130: mul
				IL_0131: stelem.i4
				IL_0132: ldarg.0
				IL_0133: ldfld int32[] Vintagestory.ServerMods.GenTerra::borderIndicesByCardinal
				IL_0138: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::West
				IL_013d: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::op_Implicit(class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal)
				IL_0142: ldloc.2
				IL_0143: ldc.i4.s 32
				IL_0145: mul
				IL_0146: ldc.i4.s 32
				IL_0148: add
				IL_0149: ldc.i4.1
				IL_014a: sub
				IL_014b: stelem.i4
				IL_014c: ldc.i4.0
				IL_014d: stloc.s 6
				IL_014f: br IL_02c3
				// loop start (head: IL_02c3)
					IL_0154: ldloc.0
					IL_0155: ldloc.s 6
					IL_0157: ldelem.ref
					IL_0158: stloc.s 7
					IL_015a: ldloc.s 7
					IL_015c: brfalse IL_02bd

					IL_0161: ldc.r4 0.0
					IL_0166: stloc.s 8
					IL_0168: ldloc.s 6
					IL_016a: switch (IL_0194, IL_01a3, IL_01c7, IL_01e2, IL_020f, IL_0227, IL_0248, IL_0254)

					IL_018f: br IL_0267

					IL_0194: ldloc.2
					IL_0195: conv.r4
					IL_0196: ldc.r4 32
					IL_019b: div
					IL_019c: stloc.s 8
					IL_019e: br IL_0267

					IL_01a3: ldc.r4 1
					IL_01a8: ldloc.1
					IL_01a9: conv.r4
					IL_01aa: ldc.r4 1
					IL_01af: add
					IL_01b0: ldc.r4 32
					IL_01b5: div
					IL_01b6: sub
					IL_01b7: ldloc.2
					IL_01b8: conv.r4
					IL_01b9: ldc.r4 32
					IL_01be: div
					IL_01bf: add
					IL_01c0: stloc.s 8
					IL_01c2: br IL_0267

					IL_01c7: ldc.r4 1
					IL_01cc: ldloc.1
					IL_01cd: conv.r4
					IL_01ce: ldc.r4 1
					IL_01d3: add
					IL_01d4: ldc.r4 32
					IL_01d9: div
					IL_01da: sub
					IL_01db: stloc.s 8
					IL_01dd: br IL_0267

					IL_01e2: ldc.r4 1
					IL_01e7: ldloc.1
					IL_01e8: conv.r4
					IL_01e9: ldc.r4 1
					IL_01ee: add
					IL_01ef: ldc.r4 32
					IL_01f4: div
					IL_01f5: sub
					IL_01f6: ldc.r4 1
					IL_01fb: add
					IL_01fc: ldloc.2
					IL_01fd: conv.r4
					IL_01fe: ldc.r4 1
					IL_0203: add
					IL_0204: ldc.r4 32
					IL_0209: div
					IL_020a: sub
					IL_020b: stloc.s 8
					IL_020d: br.s IL_0267

					IL_020f: ldc.r4 1
					IL_0214: ldloc.2
					IL_0215: conv.r4
					IL_0216: ldc.r4 1
					IL_021b: add
					IL_021c: ldc.r4 32
					IL_0221: div
					IL_0222: sub
					IL_0223: stloc.s 8
					IL_0225: br.s IL_0267

					IL_0227: ldloc.1
					IL_0228: conv.r4
					IL_0229: ldc.r4 32
					IL_022e: div
					IL_022f: ldc.r4 1
					IL_0234: add
					IL_0235: ldloc.2
					IL_0236: conv.r4
					IL_0237: ldc.r4 1
					IL_023c: add
					IL_023d: ldc.r4 32
					IL_0242: div
					IL_0243: sub
					IL_0244: stloc.s 8
					IL_0246: br.s IL_0267

					IL_0248: ldloc.1
					IL_0249: conv.r4
					IL_024a: ldc.r4 32
					IL_024f: div
					IL_0250: stloc.s 8
					IL_0252: br.s IL_0267

					IL_0254: ldloc.1
					IL_0255: conv.r4
					IL_0256: ldc.r4 32
					IL_025b: div
					IL_025c: ldloc.2
					IL_025d: conv.r4
					IL_025e: ldc.r4 32
					IL_0263: div
					IL_0264: add
					IL_0265: stloc.s 8

					IL_0267: ldc.r4 0.0
					IL_026c: ldc.r4 1
					IL_0271: ldloc.s 8
					IL_0273: sub
					IL_0274: call float32 [System.Runtime]System.Math::Max(float32, float32)
					IL_0279: dup
					IL_027a: mul
					IL_027b: stloc.s 9
					IL_027d: ldloc.s 7
					IL_027f: ldarg.0
					IL_0280: ldfld int32[] Vintagestory.ServerMods.GenTerra::borderIndicesByCardinal
					IL_0285: ldloc.s 6
					IL_0287: ldelem.i4
					IL_0288: ldelem.u2
					IL_0289: conv.r4
					IL_028a: ldc.r4 0.5
					IL_028f: add
					IL_0290: stloc.s 10
					IL_0292: ldloc.s 4
					IL_0294: ldloc.s 10
					IL_0296: conv.r8
					IL_0297: ldc.r8 0.0001
					IL_02a0: ldloc.s 9
					IL_02a2: conv.r8
					IL_02a3: call float64 [System.Runtime]System.Math::Max(float64, float64)
					IL_02a8: mul
					IL_02a9: add
					IL_02aa: stloc.s 4
					IL_02ac: ldloc.3
					IL_02ad: ldloc.s 9
					IL_02af: conv.r8
					IL_02b0: add
					IL_02b1: stloc.3
					IL_02b2: ldloc.s 5
					IL_02b4: ldloc.s 9
					IL_02b6: call float32 [System.Runtime]System.Math::Max(float32, float32)
					IL_02bb: stloc.s 5

					IL_02bd: ldloc.s 6
					IL_02bf: ldc.i4.1
					IL_02c0: add
					IL_02c1: stloc.s 6

					IL_02c3: ldloc.s 6
					IL_02c5: ldsfld class [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal[] [VintagestoryAPI]Vintagestory.API.MathTools.Cardinal::ALL
					IL_02ca: ldlen
					IL_02cb: conv.i4
					IL_02cc: blt IL_0154
				// end loop

				IL_02d1: ldarg.0
				IL_02d2: ldfld valuetype Vintagestory.ServerMods.GenTerra/WeightedTaper[] Vintagestory.ServerMods.GenTerra::taperMap
				IL_02d7: ldloc.2
				IL_02d8: ldc.i4.s 32
				IL_02da: mul
				IL_02db: ldloc.1
				IL_02dc: add
				IL_02dd: ldloca.s 11
				IL_02df: initobj Vintagestory.ServerMods.GenTerra/WeightedTaper
				IL_02e5: ldloca.s 11
				IL_02e7: ldloc.s 4
				IL_02e9: ldc.r8 0.0001
				IL_02f2: ldloc.3
				IL_02f3: call float64 [System.Runtime]System.Math::Max(float64, float64)
				IL_02f8: div
				IL_02f9: conv.r4
				IL_02fa: stfld float32 Vintagestory.ServerMods.GenTerra/WeightedTaper::TerrainYPos
				IL_02ff: ldloca.s 11
				IL_0301: ldloc.s 5
				IL_0303: stfld float32 Vintagestory.ServerMods.GenTerra/WeightedTaper::Weight
				IL_0308: ldloc.s 11
				IL_030a: stelem Vintagestory.ServerMods.GenTerra/WeightedTaper
				IL_030f: ldloc.2
				IL_0310: ldc.i4.1
				IL_0311: add
				IL_0312: stloc.2

				IL_0313: ldloc.2
				IL_0314: ldc.i4.s 32
				IL_0316: blt IL_0101
			// end loop

			IL_031b: ldloc.1
			IL_031c: ldc.i4.1
			IL_031d: add
			IL_031e: stloc.1

			IL_031f: ldloc.1
			IL_0320: ldc.i4.s 32
			IL_0322: blt IL_00d0
		// end loop

		IL_0327: ldarg.0
		IL_0328: ldfld class Vintagestory.ServerMods.NoObf.LandformsWorldProperty Vintagestory.ServerMods.GenTerra::landforms
		IL_032d: brtrue.s IL_038a

		IL_032f: ldarg.0
		IL_0330: ldsfld class Vintagestory.ServerMods.NoObf.LandformsWorldProperty Vintagestory.ServerMods.NoiseLandforms::landforms
		IL_0335: stfld class Vintagestory.ServerMods.NoObf.LandformsWorldProperty Vintagestory.ServerMods.GenTerra::landforms
		IL_033a: ldarg.0
		IL_033b: ldarg.0
		IL_033c: ldfld class Vintagestory.ServerMods.NoObf.LandformsWorldProperty Vintagestory.ServerMods.GenTerra::landforms
		IL_0341: ldfld class Vintagestory.ServerMods.NoObf.LandformVariant[] Vintagestory.ServerMods.NoObf.LandformsWorldProperty::LandFormsByIndex
		IL_0346: ldlen
		IL_0347: conv.i4
		IL_0348: newarr float32[]
		IL_034d: stfld float32[][] Vintagestory.ServerMods.GenTerra::terrainYThresholds
		IL_0352: ldc.i4.0
		IL_0353: stloc.s 12
		IL_0355: br.s IL_0379
		// loop start (head: IL_0379)
			IL_0357: ldarg.0
			IL_0358: ldfld float32[][] Vintagestory.ServerMods.GenTerra::terrainYThresholds
			IL_035d: ldloc.s 12
			IL_035f: ldarg.0
			IL_0360: ldfld class Vintagestory.ServerMods.NoObf.LandformsWorldProperty Vintagestory.ServerMods.GenTerra::landforms
			IL_0365: ldfld class Vintagestory.ServerMods.NoObf.LandformVariant[] Vintagestory.ServerMods.NoObf.LandformsWorldProperty::LandFormsByIndex
			IL_036a: ldloc.s 12
			IL_036c: ldelem.ref
			IL_036d: ldfld float32[] Vintagestory.ServerMods.NoObf.LandformVariant::TerrainYThresholds
			IL_0372: stelem.ref
			IL_0373: ldloc.s 12
			IL_0375: ldc.i4.1
			IL_0376: add
			IL_0377: stloc.s 12

			IL_0379: ldloc.s 12
			IL_037b: ldarg.0
			IL_037c: ldfld class Vintagestory.ServerMods.NoObf.LandformsWorldProperty Vintagestory.ServerMods.GenTerra::landforms
			IL_0381: ldfld class Vintagestory.ServerMods.NoObf.LandformVariant[] Vintagestory.ServerMods.NoObf.LandformsWorldProperty::LandFormsByIndex
			IL_0386: ldlen
			IL_0387: conv.i4
			IL_0388: blt.s IL_0357
		// end loop

		IL_038a: ldarg.0
		IL_038b: ldarg.1
		IL_038c: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IServerChunk[] [VintagestoryAPI]Vintagestory.API.Server.IChunkColumnGenerateRequest::get_Chunks()
		IL_0391: ldarg.1
		IL_0392: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IChunkColumnGenerateRequest::get_ChunkX()
		IL_0397: ldarg.1
		IL_0398: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IChunkColumnGenerateRequest::get_ChunkZ()
		IL_039d: ldarg.1
		IL_039e: callvirt instance bool [VintagestoryAPI]Vintagestory.API.Server.IChunkColumnGenerateRequest::get_RequiresChunkBorderSmoothing()
		IL_03a3: call instance void Vintagestory.ServerMods.GenTerra::generate(class [VintagestoryAPI]Vintagestory.API.Server.IServerChunk[], int32, int32, bool)
		IL_03a8: ret
	} // end of method GenTerra::OnChunkColumnGen

	.method private hidebysig 
		instance bool PreventSmoothing (
			int32 chunkX,
			int32 chunkZ
		) cil managed 
	{
		// Method begins at RVA 0x1398c
		// Header size: 12
		// Code size: 32 (0x20)
		.maxstack 4
		.locals init (
			[0] class [VintagestoryAPI]Vintagestory.API.Datastructures.BoolRef
		)

		IL_0000: newobj instance void [VintagestoryAPI]Vintagestory.API.Datastructures.BoolRef::.ctor()
		IL_0005: stloc.0
		IL_0006: ldarg.0
		IL_0007: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_000c: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IServerEventAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_Event()
		IL_0011: ldarg.1
		IL_0012: ldarg.2
		IL_0013: ldloc.0
		IL_0014: callvirt instance void [VintagestoryAPI]Vintagestory.API.Server.IServerEventAPI::IsTerrainHeightSmoothingPrevented(int32, int32, class [VintagestoryAPI]Vintagestory.API.Datastructures.BoolRef)
		IL_0019: ldloc.0
		IL_001a: callvirt instance bool [VintagestoryAPI]Vintagestory.API.Datastructures.BoolRef::GetValue()
		IL_001f: ret
	} // end of method GenTerra::PreventSmoothing

	.method private hidebysig 
		instance void generate (
			class [VintagestoryAPI]Vintagestory.API.Server.IServerChunk[] chunks,
			int32 chunkX,
			int32 chunkZ,
			bool requiresChunkBorderSmoothing
		) cil managed 
	{
		// Method begins at RVA 0x139b8
		// Header size: 12
		// Code size: 1866 (0x74a)
		.maxstack 7
		.locals init (
			[0] class Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0',
			[1] class [VintagestoryAPI]Vintagestory.API.Common.IMapChunk,
			[2] class [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D,
			[3] int32,
			[4] float32,
			[5] int32,
			[6] int32,
			[7] int32,
			[8] int32,
			[9] int32,
			[10] int32,
			[11] class [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D,
			[12] int32,
			[13] float32,
			[14] float32[],
			[15] uint16[],
			[16] uint16[],
			[17] class [VintagestoryAPI]Vintagestory.API.Common.IChunkBlocks,
			[18] int32,
			[19] int32,
			[20] int32,
			[21] int32,
			[22] uint16,
			[23] float32,
			[24] float32,
			[25] int32,
			[26] int32,
			[27] int32,
			[28] int32,
			[29] valuetype Vintagestory.ServerMods.GenTerra/ColumnResult,
			[30] int32,
			[31] float32,
			[32] int32,
			[33] int32,
			[34] int32,
			[35] int32
		)

		IL_0000: newobj instance void Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::.ctor()
		IL_0005: stloc.0
		IL_0006: ldloc.0
		IL_0007: ldarg.0
		IL_0008: stfld class Vintagestory.ServerMods.GenTerra Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<>4__this'
		IL_000d: ldloc.0
		IL_000e: ldarg.2
		IL_000f: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkX
		IL_0014: ldloc.0
		IL_0015: ldarg.3
		IL_0016: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkZ
		IL_001b: ldloc.0
		IL_001c: ldarg.s requiresChunkBorderSmoothing
		IL_001e: stfld bool Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::requiresChunkBorderSmoothing
		IL_0023: ldarg.1
		IL_0024: ldc.i4.0
		IL_0025: ldelem.ref
		IL_0026: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapChunk [VintagestoryAPI]Vintagestory.API.Common.IWorldChunk::get_MapChunk()
		IL_002b: stloc.1
		IL_002c: ldloc.0
		IL_002d: ldc.i4.0
		IL_002e: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapUpLeft
		IL_0033: ldloc.0
		IL_0034: ldc.i4.0
		IL_0035: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapUpRight
		IL_003a: ldloc.0
		IL_003b: ldc.i4.0
		IL_003c: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapBotLeft
		IL_0041: ldloc.0
		IL_0042: ldc.i4.0
		IL_0043: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapBotRight
		IL_0048: ldarg.1
		IL_0049: ldc.i4.0
		IL_004a: ldelem.ref
		IL_004b: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapChunk [VintagestoryAPI]Vintagestory.API.Common.IWorldChunk::get_MapChunk()
		IL_0050: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapRegion [VintagestoryAPI]Vintagestory.API.Common.IMapChunk::get_MapRegion()
		IL_0055: callvirt instance class [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D [VintagestoryAPI]Vintagestory.API.Common.IMapRegion::get_ClimateMap()
		IL_005a: ldarg.1
		IL_005b: ldc.i4.0
		IL_005c: ldelem.ref
		IL_005d: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapChunk [VintagestoryAPI]Vintagestory.API.Common.IWorldChunk::get_MapChunk()
		IL_0062: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapRegion [VintagestoryAPI]Vintagestory.API.Common.IMapChunk::get_MapRegion()
		IL_0067: callvirt instance class [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D [VintagestoryAPI]Vintagestory.API.Common.IMapRegion::get_OceanMap()
		IL_006c: stloc.2
		IL_006d: ldarg.0
		IL_006e: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0073: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_0078: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_RegionSize()
		IL_007d: ldc.i4.s 32
		IL_007f: div
		IL_0080: stloc.3
		IL_0081: dup
		IL_0082: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::get_InnerSize()
		IL_0087: conv.r4
		IL_0088: ldloc.3
		IL_0089: conv.r4
		IL_008a: div
		IL_008b: stloc.s 4
		IL_008d: ldloc.0
		IL_008e: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkX
		IL_0093: ldloc.3
		IL_0094: rem
		IL_0095: stloc.s 5
		IL_0097: ldloc.0
		IL_0098: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkZ
		IL_009d: ldloc.3
		IL_009e: rem
		IL_009f: stloc.s 6
		IL_00a1: dup
		IL_00a2: ldloc.s 5
		IL_00a4: conv.r4
		IL_00a5: ldloc.s 4
		IL_00a7: mul
		IL_00a8: conv.i4
		IL_00a9: ldloc.s 6
		IL_00ab: conv.r4
		IL_00ac: ldloc.s 4
		IL_00ae: mul
		IL_00af: conv.i4
		IL_00b0: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_00b5: stloc.s 7
		IL_00b7: dup
		IL_00b8: ldloc.s 5
		IL_00ba: conv.r4
		IL_00bb: ldloc.s 4
		IL_00bd: mul
		IL_00be: ldloc.s 4
		IL_00c0: add
		IL_00c1: conv.i4
		IL_00c2: ldloc.s 6
		IL_00c4: conv.r4
		IL_00c5: ldloc.s 4
		IL_00c7: mul
		IL_00c8: conv.i4
		IL_00c9: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_00ce: stloc.s 8
		IL_00d0: dup
		IL_00d1: ldloc.s 5
		IL_00d3: conv.r4
		IL_00d4: ldloc.s 4
		IL_00d6: mul
		IL_00d7: conv.i4
		IL_00d8: ldloc.s 6
		IL_00da: conv.r4
		IL_00db: ldloc.s 4
		IL_00dd: mul
		IL_00de: ldloc.s 4
		IL_00e0: add
		IL_00e1: conv.i4
		IL_00e2: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_00e7: stloc.s 9
		IL_00e9: ldloc.s 5
		IL_00eb: conv.r4
		IL_00ec: ldloc.s 4
		IL_00ee: mul
		IL_00ef: ldloc.s 4
		IL_00f1: add
		IL_00f2: conv.i4
		IL_00f3: ldloc.s 6
		IL_00f5: conv.r4
		IL_00f6: ldloc.s 4
		IL_00f8: mul
		IL_00f9: ldloc.s 4
		IL_00fb: add
		IL_00fc: conv.i4
		IL_00fd: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_0102: stloc.s 10
		IL_0104: ldloc.0
		IL_0105: ldc.i4.0
		IL_0106: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanUpLeft
		IL_010b: ldloc.0
		IL_010c: ldc.i4.0
		IL_010d: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanUpRight
		IL_0112: ldloc.0
		IL_0113: ldc.i4.0
		IL_0114: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanBotLeft
		IL_0119: ldloc.0
		IL_011a: ldc.i4.0
		IL_011b: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanBotRight
		IL_0120: ldloc.2
		IL_0121: brfalse IL_01b2

		IL_0126: ldloc.2
		IL_0127: ldfld int32[] [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::Data
		IL_012c: ldlen
		IL_012d: brfalse IL_01b2

		IL_0132: ldloc.2
		IL_0133: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::get_InnerSize()
		IL_0138: conv.r4
		IL_0139: ldloc.3
		IL_013a: conv.r4
		IL_013b: div
		IL_013c: stloc.s 23
		IL_013e: ldloc.0
		IL_013f: ldloc.2
		IL_0140: ldloc.s 5
		IL_0142: conv.r4
		IL_0143: ldloc.s 23
		IL_0145: mul
		IL_0146: conv.i4
		IL_0147: ldloc.s 6
		IL_0149: conv.r4
		IL_014a: ldloc.s 23
		IL_014c: mul
		IL_014d: conv.i4
		IL_014e: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_0153: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanUpLeft
		IL_0158: ldloc.0
		IL_0159: ldloc.2
		IL_015a: ldloc.s 5
		IL_015c: conv.r4
		IL_015d: ldloc.s 23
		IL_015f: mul
		IL_0160: ldloc.s 23
		IL_0162: add
		IL_0163: conv.i4
		IL_0164: ldloc.s 6
		IL_0166: conv.r4
		IL_0167: ldloc.s 23
		IL_0169: mul
		IL_016a: conv.i4
		IL_016b: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_0170: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanUpRight
		IL_0175: ldloc.0
		IL_0176: ldloc.2
		IL_0177: ldloc.s 5
		IL_0179: conv.r4
		IL_017a: ldloc.s 23
		IL_017c: mul
		IL_017d: conv.i4
		IL_017e: ldloc.s 6
		IL_0180: conv.r4
		IL_0181: ldloc.s 23
		IL_0183: mul
		IL_0184: ldloc.s 23
		IL_0186: add
		IL_0187: conv.i4
		IL_0188: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_018d: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanBotLeft
		IL_0192: ldloc.0
		IL_0193: ldloc.2
		IL_0194: ldloc.s 5
		IL_0196: conv.r4
		IL_0197: ldloc.s 23
		IL_0199: mul
		IL_019a: ldloc.s 23
		IL_019c: add
		IL_019d: conv.i4
		IL_019e: ldloc.s 6
		IL_01a0: conv.r4
		IL_01a1: ldloc.s 23
		IL_01a3: mul
		IL_01a4: ldloc.s 23
		IL_01a6: add
		IL_01a7: conv.i4
		IL_01a8: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_01ad: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanBotRight

		IL_01b2: ldarg.1
		IL_01b3: ldc.i4.0
		IL_01b4: ldelem.ref
		IL_01b5: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapChunk [VintagestoryAPI]Vintagestory.API.Common.IWorldChunk::get_MapChunk()
		IL_01ba: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapRegion [VintagestoryAPI]Vintagestory.API.Common.IMapChunk::get_MapRegion()
		IL_01bf: callvirt instance class [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D [VintagestoryAPI]Vintagestory.API.Common.IMapRegion::get_UpheavelMap()
		IL_01c4: stloc.s 11
		IL_01c6: ldloc.s 11
		IL_01c8: brfalse IL_0252

		IL_01cd: ldloc.s 11
		IL_01cf: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::get_InnerSize()
		IL_01d4: conv.r4
		IL_01d5: ldloc.3
		IL_01d6: conv.r4
		IL_01d7: div
		IL_01d8: stloc.s 24
		IL_01da: ldloc.0
		IL_01db: ldloc.s 11
		IL_01dd: ldloc.s 5
		IL_01df: conv.r4
		IL_01e0: ldloc.s 24
		IL_01e2: mul
		IL_01e3: conv.i4
		IL_01e4: ldloc.s 6
		IL_01e6: conv.r4
		IL_01e7: ldloc.s 24
		IL_01e9: mul
		IL_01ea: conv.i4
		IL_01eb: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_01f0: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapUpLeft
		IL_01f5: ldloc.0
		IL_01f6: ldloc.s 11
		IL_01f8: ldloc.s 5
		IL_01fa: conv.r4
		IL_01fb: ldloc.s 24
		IL_01fd: mul
		IL_01fe: ldloc.s 24
		IL_0200: add
		IL_0201: conv.i4
		IL_0202: ldloc.s 6
		IL_0204: conv.r4
		IL_0205: ldloc.s 24
		IL_0207: mul
		IL_0208: conv.i4
		IL_0209: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_020e: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapUpRight
		IL_0213: ldloc.0
		IL_0214: ldloc.s 11
		IL_0216: ldloc.s 5
		IL_0218: conv.r4
		IL_0219: ldloc.s 24
		IL_021b: mul
		IL_021c: conv.i4
		IL_021d: ldloc.s 6
		IL_021f: conv.r4
		IL_0220: ldloc.s 24
		IL_0222: mul
		IL_0223: ldloc.s 24
		IL_0225: add
		IL_0226: conv.i4
		IL_0227: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_022c: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapBotLeft
		IL_0231: ldloc.0
		IL_0232: ldloc.s 11
		IL_0234: ldloc.s 5
		IL_0236: conv.r4
		IL_0237: ldloc.s 24
		IL_0239: mul
		IL_023a: ldloc.s 24
		IL_023c: add
		IL_023d: conv.i4
		IL_023e: ldloc.s 6
		IL_0240: conv.r4
		IL_0241: ldloc.s 24
		IL_0243: mul
		IL_0244: ldloc.s 24
		IL_0246: add
		IL_0247: conv.i4
		IL_0248: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::GetUnpaddedInt(int32, int32)
		IL_024d: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::upheavalMapBotRight

		IL_0252: ldarg.0
		IL_0253: ldfld class Vintagestory.ServerMods.NoObf.GlobalConfig Vintagestory.ServerMods.ModStdWorldGen::gcfg
		IL_0258: ldfld int32 Vintagestory.ServerMods.NoObf.GlobalConfig::defaultRockId
		IL_025d: stloc.s 12
		IL_025f: ldloc.0
		IL_0260: ldarg.0
		IL_0261: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0266: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_026b: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeY()
		IL_0270: ldc.i4 256
		IL_0275: div
		IL_0276: conv.r4
		IL_0277: ldc.r4 0.33333
		IL_027c: mul
		IL_027d: stfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::oceanicityFac
		IL_0282: ldloc.1
		IL_0283: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapRegion [VintagestoryAPI]Vintagestory.API.Common.IMapChunk::get_MapRegion()
		IL_0288: callvirt instance class [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D [VintagestoryAPI]Vintagestory.API.Common.IMapRegion::get_LandformMap()
		IL_028d: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::get_InnerSize()
		IL_0292: ldloc.3
		IL_0293: div
		IL_0294: conv.r4
		IL_0295: stloc.s 13
		IL_0297: ldloc.0
		IL_0298: ldloc.0
		IL_0299: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkX
		IL_029e: ldloc.3
		IL_029f: rem
		IL_02a0: conv.r4
		IL_02a1: ldloc.s 13
		IL_02a3: mul
		IL_02a4: stfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseX
		IL_02a9: ldloc.0
		IL_02aa: ldloc.0
		IL_02ab: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkZ
		IL_02b0: ldloc.3
		IL_02b1: rem
		IL_02b2: conv.r4
		IL_02b3: ldloc.s 13
		IL_02b5: mul
		IL_02b6: stfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseZ
		IL_02bb: ldloc.0
		IL_02bc: ldarg.0
		IL_02bd: ldloc.1
		IL_02be: ldloc.0
		IL_02bf: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkX
		IL_02c4: ldloc.3
		IL_02c5: div
		IL_02c6: ldloc.0
		IL_02c7: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkZ
		IL_02cc: ldloc.3
		IL_02cd: div
		IL_02ce: call instance class Vintagestory.ServerMods.LerpedWeightedIndex2DMap Vintagestory.ServerMods.GenTerra::GetOrLoadLerpedLandformMap(class [VintagestoryAPI]Vintagestory.API.Common.IMapChunk, int32, int32)
		IL_02d3: stfld class Vintagestory.ServerMods.LerpedWeightedIndex2DMap Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::landLerpMap
		IL_02d8: ldarg.0
		IL_02d9: ldfld class [System.Threading]System.Threading.ThreadLocal`1<valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData> Vintagestory.ServerMods.GenTerra::tempDataThreadLocal
		IL_02de: callvirt instance !0 class [System.Threading]System.Threading.ThreadLocal`1<valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData>::get_Value()
		IL_02e3: ldfld float32[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::landformWeights
		IL_02e8: stloc.s 14
		IL_02ea: ldarg.0
		IL_02eb: ldloc.0
		IL_02ec: ldfld class Vintagestory.ServerMods.LerpedWeightedIndex2DMap Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::landLerpMap
		IL_02f1: ldloc.0
		IL_02f2: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseX
		IL_02f7: ldloc.0
		IL_02f8: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseZ
		IL_02fd: ldloc.s 14
		IL_02ff: callvirt instance float32[] Vintagestory.ServerMods.LerpedWeightedIndex2DMap::WeightsAt(float32, float32, float32[])
		IL_0304: ldloc.0
		IL_0305: ldflda float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octNoiseX0
		IL_030a: ldloc.0
		IL_030b: ldflda float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octThX0
		IL_0310: call instance void Vintagestory.ServerMods.GenTerra::GetInterpolatedOctaves(float32[], float64[]&, float64[]&)
		IL_0315: ldarg.0
		IL_0316: ldloc.0
		IL_0317: ldfld class Vintagestory.ServerMods.LerpedWeightedIndex2DMap Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::landLerpMap
		IL_031c: ldloc.0
		IL_031d: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseX
		IL_0322: ldloc.s 13
		IL_0324: add
		IL_0325: ldloc.0
		IL_0326: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseZ
		IL_032b: ldloc.s 14
		IL_032d: callvirt instance float32[] Vintagestory.ServerMods.LerpedWeightedIndex2DMap::WeightsAt(float32, float32, float32[])
		IL_0332: ldloc.0
		IL_0333: ldflda float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octNoiseX1
		IL_0338: ldloc.0
		IL_0339: ldflda float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octThX1
		IL_033e: call instance void Vintagestory.ServerMods.GenTerra::GetInterpolatedOctaves(float32[], float64[]&, float64[]&)
		IL_0343: ldarg.0
		IL_0344: ldloc.0
		IL_0345: ldfld class Vintagestory.ServerMods.LerpedWeightedIndex2DMap Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::landLerpMap
		IL_034a: ldloc.0
		IL_034b: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseX
		IL_0350: ldloc.0
		IL_0351: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseZ
		IL_0356: ldloc.s 13
		IL_0358: add
		IL_0359: ldloc.s 14
		IL_035b: callvirt instance float32[] Vintagestory.ServerMods.LerpedWeightedIndex2DMap::WeightsAt(float32, float32, float32[])
		IL_0360: ldloc.0
		IL_0361: ldflda float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octNoiseX2
		IL_0366: ldloc.0
		IL_0367: ldflda float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octThX2
		IL_036c: call instance void Vintagestory.ServerMods.GenTerra::GetInterpolatedOctaves(float32[], float64[]&, float64[]&)
		IL_0371: ldarg.0
		IL_0372: ldloc.0
		IL_0373: ldfld class Vintagestory.ServerMods.LerpedWeightedIndex2DMap Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::landLerpMap
		IL_0378: ldloc.0
		IL_0379: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseX
		IL_037e: ldloc.s 13
		IL_0380: add
		IL_0381: ldloc.0
		IL_0382: ldfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::baseZ
		IL_0387: ldloc.s 13
		IL_0389: add
		IL_038a: ldloc.s 14
		IL_038c: callvirt instance float32[] Vintagestory.ServerMods.LerpedWeightedIndex2DMap::WeightsAt(float32, float32, float32[])
		IL_0391: ldloc.0
		IL_0392: ldflda float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octNoiseX3
		IL_0397: ldloc.0
		IL_0398: ldflda float64[] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::octThX3
		IL_039d: call instance void Vintagestory.ServerMods.GenTerra::GetInterpolatedOctaves(float32[], float64[]&, float64[]&)
		IL_03a2: ldloc.0
		IL_03a3: ldarg.0
		IL_03a4: ldfld float32[][] Vintagestory.ServerMods.GenTerra::terrainYThresholds
		IL_03a9: stfld float32[][] Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::terrainYThresholds
		IL_03ae: ldarg.1
		IL_03af: ldc.i4.0
		IL_03b0: ldelem.ref
		IL_03b1: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapChunk [VintagestoryAPI]Vintagestory.API.Common.IWorldChunk::get_MapChunk()
		IL_03b6: callvirt instance uint16[] [VintagestoryAPI]Vintagestory.API.Common.IMapChunk::get_RainHeightMap()
		IL_03bb: stloc.s 15
		IL_03bd: ldarg.1
		IL_03be: ldc.i4.0
		IL_03bf: ldelem.ref
		IL_03c0: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapChunk [VintagestoryAPI]Vintagestory.API.Common.IWorldChunk::get_MapChunk()
		IL_03c5: callvirt instance uint16[] [VintagestoryAPI]Vintagestory.API.Common.IMapChunk::get_WorldGenTerrainHeightMap()
		IL_03ca: stloc.s 16
		IL_03cc: ldloc.0
		IL_03cd: ldarg.0
		IL_03ce: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_03d3: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_03d8: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeY()
		IL_03dd: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::mapsizeY
		IL_03e2: ldloc.0
		IL_03e3: ldarg.0
		IL_03e4: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_03e9: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_03ee: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeY()
		IL_03f3: ldc.i4.2
		IL_03f4: sub
		IL_03f5: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::mapsizeYm2
		IL_03fa: ldloc.0
		IL_03fb: ldloc.0
		IL_03fc: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::mapsizeY
		IL_0401: conv.r4
		IL_0402: ldc.r4 0.9
		IL_0407: mul
		IL_0408: conv.i4
		IL_0409: stfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::taperThreshold
		IL_040e: ldloc.0
		IL_040f: ldc.r8 255
		IL_0418: stfld float64 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::geoUpheavalAmplitude
		IL_041d: ldloc.0
		IL_041e: ldloc.s 13
		IL_0420: ldc.r4 0.03125
		IL_0425: mul
		IL_0426: stfld float32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkPixelBlockStep
		IL_042b: ldloc.0
		IL_042c: ldc.r8 0.5
		IL_0435: ldsfld float64 Vintagestory.ServerMods.TerraGenConfig::terrainNoiseVerticalScale
		IL_043a: div
		IL_043b: stfld float64 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::verticalNoiseRelativeFrequency
		IL_0440: ldarg.0
		IL_0441: ldfld bool[] Vintagestory.ServerMods.GenTerra::layerFullySolid
		IL_0446: ldc.i4.1
		IL_0447: call void [System.Runtime]System.Array::Fill<bool>(!!0[], !!0)
		IL_044c: ldarg.0
		IL_044d: ldfld bool[] Vintagestory.ServerMods.GenTerra::layerFullyEmpty
		IL_0452: ldc.i4.1
		IL_0453: call void [System.Runtime]System.Array::Fill<bool>(!!0[], !!0)
		IL_0458: ldarg.0
		IL_0459: ldfld bool[] Vintagestory.ServerMods.GenTerra::layerFullyEmpty
		IL_045e: ldloc.0
		IL_045f: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::mapsizeY
		IL_0464: ldc.i4.1
		IL_0465: sub
		IL_0466: ldc.i4.0
		IL_0467: stelem.i1
		IL_0468: ldc.i4.0
		IL_0469: ldc.i4 1024
		IL_046e: newobj instance void [System.Threading.Tasks.Parallel]System.Threading.Tasks.ParallelOptions::.ctor()
		IL_0473: dup
		IL_0474: ldarg.0
		IL_0475: ldfld int32 Vintagestory.ServerMods.GenTerra::maxThreads
		IL_047a: callvirt instance void [System.Threading.Tasks.Parallel]System.Threading.Tasks.ParallelOptions::set_MaxDegreeOfParallelism(int32)
		IL_047f: ldloc.0
		IL_0480: ldftn instance valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<generate>b__0'()
		IL_0486: newobj instance void class [System.Runtime]System.Func`1<valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData>::.ctor(object, native int)
		IL_048b: ldloc.0
		IL_048c: ldftn instance valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<generate>b__1'(int32, class [System.Threading.Tasks.Parallel]System.Threading.Tasks.ParallelLoopState, valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData)
		IL_0492: newobj instance void class [System.Runtime]System.Func`4<int32, class [System.Threading.Tasks.Parallel]System.Threading.Tasks.ParallelLoopState, valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData, valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData>::.ctor(object, native int)
		IL_0497: ldloc.0
		IL_0498: ldftn instance void Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::'<generate>b__2'(valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData)
		IL_049e: newobj instance void class [System.Runtime]System.Action`1<valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData>::.ctor(object, native int)
		IL_04a3: call valuetype [System.Threading.Tasks.Parallel]System.Threading.Tasks.ParallelLoopResult [System.Threading.Tasks.Parallel]System.Threading.Tasks.Parallel::For<valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData>(int32, int32, class [System.Threading.Tasks.Parallel]System.Threading.Tasks.ParallelOptions, class [System.Runtime]System.Func`1<!!0>, class [System.Runtime]System.Func`4<int32, class [System.Threading.Tasks.Parallel]System.Threading.Tasks.ParallelLoopState, !!0, !!0>, class [System.Runtime]System.Action`1<!!0>)
		IL_04a8: pop
		IL_04a9: ldarg.1
		IL_04aa: ldc.i4.0
		IL_04ab: ldelem.ref
		IL_04ac: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IChunkBlocks [VintagestoryAPI]Vintagestory.API.Common.IWorldChunk::get_Data()
		IL_04b1: stloc.s 17
		IL_04b3: ldloc.s 17
		IL_04b5: ldc.i4.0
		IL_04b6: ldc.i4.s 32
		IL_04b8: ldc.i4.s 32
		IL_04ba: ldarg.0
		IL_04bb: ldfld class Vintagestory.ServerMods.NoObf.GlobalConfig Vintagestory.ServerMods.ModStdWorldGen::gcfg
		IL_04c0: ldfld int32 Vintagestory.ServerMods.NoObf.GlobalConfig::mantleBlockId
		IL_04c5: callvirt instance void [VintagestoryAPI]Vintagestory.API.Common.IChunkBlocks::SetBlockBulk(int32, int32, int32, int32)
		IL_04ca: ldc.i4.1
		IL_04cb: stloc.s 18
		IL_04cd: br.s IL_050d
		// loop start (head: IL_050d)
			IL_04cf: ldarg.0
			IL_04d0: ldfld bool[] Vintagestory.ServerMods.GenTerra::layerFullySolid
			IL_04d5: ldloc.s 18
			IL_04d7: ldelem.u1
			IL_04d8: brfalse.s IL_0519

			IL_04da: ldloc.s 18
			IL_04dc: ldc.i4.s 32
			IL_04de: rem
			IL_04df: brtrue.s IL_04ef

			IL_04e1: ldarg.1
			IL_04e2: ldloc.s 18
			IL_04e4: ldc.i4.s 32
			IL_04e6: div
			IL_04e7: ldelem.ref
			IL_04e8: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IChunkBlocks [VintagestoryAPI]Vintagestory.API.Common.IWorldChunk::get_Data()
			IL_04ed: stloc.s 17

			IL_04ef: ldloc.s 17
			IL_04f1: ldloc.s 18
			IL_04f3: ldc.i4.s 32
			IL_04f5: rem
			IL_04f6: ldc.i4.s 32
			IL_04f8: mul
			IL_04f9: ldc.i4.s 32
			IL_04fb: mul
			IL_04fc: ldc.i4.s 32
			IL_04fe: ldc.i4.s 32
			IL_0500: ldloc.s 12
			IL_0502: callvirt instance void [VintagestoryAPI]Vintagestory.API.Common.IChunkBlocks::SetBlockBulk(int32, int32, int32, int32)
			IL_0507: ldloc.s 18
			IL_0509: ldc.i4.1
			IL_050a: add
			IL_050b: stloc.s 18

			IL_050d: ldloc.s 18
			IL_050f: ldloc.0
			IL_0510: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::mapsizeY
			IL_0515: ldc.i4.1
			IL_0516: sub
			IL_0517: blt.s IL_04cf
		// end loop

		IL_0519: ldsfld int32 Vintagestory.ServerMods.TerraGenConfig::seaLevel
		IL_051e: stloc.s 19
		IL_0520: ldc.i4.0
		IL_0521: stloc.s 20
		IL_0523: ldloc.0
		IL_0524: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::mapsizeY
		IL_0529: ldc.i4.2
		IL_052a: sub
		IL_052b: stloc.s 21
		IL_052d: br.s IL_0535
		// loop start (head: IL_0535)
			IL_052f: ldloc.s 21
			IL_0531: ldc.i4.1
			IL_0532: sub
			IL_0533: stloc.s 21

			IL_0535: ldloc.s 21
			IL_0537: ldloc.s 18
			IL_0539: blt.s IL_0546

			IL_053b: ldarg.0
			IL_053c: ldfld bool[] Vintagestory.ServerMods.GenTerra::layerFullyEmpty
			IL_0541: ldloc.s 21
			IL_0543: ldelem.u1
			IL_0544: brtrue.s IL_052f
		// end loop

		IL_0546: ldloc.s 21
		IL_0548: ldloc.s 19
		IL_054a: bge.s IL_0550

		IL_054c: ldloc.s 19
		IL_054e: stloc.s 21

		IL_0550: ldloc.s 21
		IL_0552: ldc.i4.1
		IL_0553: add
		IL_0554: stloc.s 21
		IL_0556: ldc.i4.0
		IL_0557: stloc.s 25
		IL_0559: br IL_070d
		// loop start (head: IL_070d)
			IL_055e: ldloc.0
			IL_055f: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkZ
			IL_0564: ldc.i4.s 32
			IL_0566: mul
			IL_0567: ldloc.s 25
			IL_0569: add
			IL_056a: stloc.s 26
			IL_056c: ldarg.0
			IL_056d: ldc.i4.0
			IL_056e: ldloc.s 25
			IL_0570: call instance int32 Vintagestory.ServerMods.GenTerra::ChunkIndex2d(int32, int32)
			IL_0575: stloc.s 27
			IL_0577: ldc.i4.0
			IL_0578: stloc.s 28
			IL_057a: br IL_06fe
			// loop start (head: IL_06fe)
				IL_057f: ldarg.0
				IL_0580: ldfld valuetype Vintagestory.ServerMods.GenTerra/ColumnResult[] Vintagestory.ServerMods.GenTerra::columnResults
				IL_0585: ldloc.s 27
				IL_0587: ldelem Vintagestory.ServerMods.GenTerra/ColumnResult
				IL_058c: stloc.s 29
				IL_058e: ldloc.s 29
				IL_0590: ldfld int32 Vintagestory.ServerMods.GenTerra/ColumnResult::WaterBlockID
				IL_0595: stloc.s 30
				IL_0597: ldloc.s 30
				IL_0599: stloc.s 20
				IL_059b: ldloc.s 18
				IL_059d: ldloc.s 19
				IL_059f: bge IL_062f

				IL_05a4: ldloc.s 30
				IL_05a6: ldarg.0
				IL_05a7: ldfld class Vintagestory.ServerMods.NoObf.GlobalConfig Vintagestory.ServerMods.ModStdWorldGen::gcfg
				IL_05ac: ldfld int32 Vintagestory.ServerMods.NoObf.GlobalConfig::saltWaterBlockId
				IL_05b1: beq.s IL_062f

				IL_05b3: ldloc.s 29
				IL_05b5: ldfld class [System.Collections]System.Collections.BitArray Vintagestory.ServerMods.GenTerra/ColumnResult::ColumnBlockSolidities
				IL_05ba: ldloc.s 19
				IL_05bc: ldc.i4.1
				IL_05bd: sub
				IL_05be: callvirt instance bool [System.Collections]System.Collections.BitArray::get_Item(int32)
				IL_05c3: brtrue.s IL_062f

				IL_05c5: ldloc.s 28
				IL_05c7: conv.r4
				IL_05c8: ldc.r4 0.03125
				IL_05cd: mul
				IL_05ce: ldloc.s 25
				IL_05d0: conv.r4
				IL_05d1: ldc.r4 0.03125
				IL_05d6: mul
				IL_05d7: ldloc.s 7
				IL_05d9: ldloc.s 8
				IL_05db: ldloc.s 9
				IL_05dd: ldloc.s 10
				IL_05df: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.GameMath::BiLerpRgbColor(float32, float32, int32, int32, int32, int32)
				IL_05e4: ldc.i4.s 16
				IL_05e6: shr
				IL_05e7: ldc.i4 255
				IL_05ec: and
				IL_05ed: ldarg.0
				IL_05ee: ldfld class [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise Vintagestory.ServerMods.GenTerra::distort2dx
				IL_05f3: ldloc.0
				IL_05f4: ldfld int32 Vintagestory.ServerMods.GenTerra/'<>c__DisplayClass34_0'::chunkX
				IL_05f9: ldc.i4.s 32
				IL_05fb: mul
				IL_05fc: ldloc.s 28
				IL_05fe: add
				IL_05ff: conv.r8
				IL_0600: ldloc.s 26
				IL_0602: conv.r8
				IL_0603: callvirt instance float64 [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise::Noise(float64, float64)
				IL_0608: conv.r4
				IL_0609: ldc.r4 20
				IL_060e: div
				IL_060f: stloc.s 31
				IL_0611: ldc.i4.0
				IL_0612: call float32 [VintagestoryAPI]Vintagestory.API.Common.Climate::GetScaledAdjustedTemperatureFloat(int32, int32)
				IL_0617: ldloc.s 31
				IL_0619: add
				IL_061a: ldsfld int32 Vintagestory.ServerMods.TerraGenConfig::WaterFreezingTempOnGen
				IL_061f: conv.r4
				IL_0620: bge.un.s IL_062f

				IL_0622: ldarg.0
				IL_0623: ldfld class Vintagestory.ServerMods.NoObf.GlobalConfig Vintagestory.ServerMods.ModStdWorldGen::gcfg
				IL_0628: ldfld int32 Vintagestory.ServerMods.NoObf.GlobalConfig::lakeIceBlockId
				IL_062d: stloc.s 20

				IL_062f: ldloc.s 16
				IL_0631: ldloc.s 27
				IL_0633: ldloc.s 18
				IL_0635: ldc.i4.1
				IL_0636: sub
				IL_0637: conv.u2
				IL_0638: stelem.i2
				IL_0639: ldloc.s 15
				IL_063b: ldloc.s 27
				IL_063d: ldloc.s 18
				IL_063f: ldc.i4.1
				IL_0640: sub
				IL_0641: conv.u2
				IL_0642: stelem.i2
				IL_0643: ldarg.1
				IL_0644: ldloc.s 18
				IL_0646: ldc.i4.s 32
				IL_0648: div
				IL_0649: ldelem.ref
				IL_064a: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IChunkBlocks [VintagestoryAPI]Vintagestory.API.Common.IWorldChunk::get_Data()
				IL_064f: stloc.s 17
				IL_0651: ldloc.s 18
				IL_0653: stloc.s 32
				IL_0655: br IL_06e9
				// loop start (head: IL_06e9)
					IL_065a: ldloc.s 32
					IL_065c: ldc.i4.s 32
					IL_065e: rem
					IL_065f: stloc.s 33
					IL_0661: ldloc.s 29
					IL_0663: ldfld class [System.Collections]System.Collections.BitArray Vintagestory.ServerMods.GenTerra/ColumnResult::ColumnBlockSolidities
					IL_0668: ldloc.s 32
					IL_066a: callvirt instance bool [System.Collections]System.Collections.BitArray::get_Item(int32)
					IL_066f: brfalse.s IL_0698

					IL_0671: ldloc.s 16
					IL_0673: ldloc.s 27
					IL_0675: ldloc.s 32
					IL_0677: conv.u2
					IL_0678: stelem.i2
					IL_0679: ldloc.s 15
					IL_067b: ldloc.s 27
					IL_067d: ldloc.s 32
					IL_067f: conv.u2
					IL_0680: stelem.i2
					IL_0681: ldloc.s 17
					IL_0683: ldarg.0
					IL_0684: ldloc.s 28
					IL_0686: ldloc.s 33
					IL_0688: ldloc.s 25
					IL_068a: call instance int32 Vintagestory.ServerMods.GenTerra::ChunkIndex3d(int32, int32, int32)
					IL_068f: ldloc.s 12
					IL_0691: callvirt instance void [VintagestoryAPI]Vintagestory.API.Common.IChunkBlocks::set_Item(int32, int32)
					IL_0696: br.s IL_06cd

					IL_0698: ldloc.s 32
					IL_069a: ldloc.s 19
					IL_069c: bge.s IL_06cd

					IL_069e: ldloc.s 32
					IL_06a0: ldloc.s 19
					IL_06a2: ldc.i4.1
					IL_06a3: sub
					IL_06a4: bne.un.s IL_06b4

					IL_06a6: ldloc.s 15
					IL_06a8: ldloc.s 27
					IL_06aa: ldloc.s 32
					IL_06ac: conv.u2
					IL_06ad: stelem.i2
					IL_06ae: ldloc.s 20
					IL_06b0: stloc.s 34
					IL_06b2: br.s IL_06b8

					IL_06b4: ldloc.s 30
					IL_06b6: stloc.s 34

					IL_06b8: ldloc.s 17
					IL_06ba: ldarg.0
					IL_06bb: ldloc.s 28
					IL_06bd: ldloc.s 33
					IL_06bf: ldloc.s 25
					IL_06c1: call instance int32 Vintagestory.ServerMods.GenTerra::ChunkIndex3d(int32, int32, int32)
					IL_06c6: ldloc.s 34
					IL_06c8: callvirt instance void [VintagestoryAPI]Vintagestory.API.Common.IChunkBlocks::SetFluid(int32, int32)

					IL_06cd: ldloc.s 33
					IL_06cf: ldc.i4.s 31
					IL_06d1: bne.un.s IL_06e3

					IL_06d3: ldarg.1
					IL_06d4: ldloc.s 32
					IL_06d6: ldc.i4.1
					IL_06d7: add
					IL_06d8: ldc.i4.s 32
					IL_06da: div
					IL_06db: ldelem.ref
					IL_06dc: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IChunkBlocks [VintagestoryAPI]Vintagestory.API.Common.IWorldChunk::get_Data()
					IL_06e1: stloc.s 17

					IL_06e3: ldloc.s 32
					IL_06e5: ldc.i4.1
					IL_06e6: add
					IL_06e7: stloc.s 32

					IL_06e9: ldloc.s 32
					IL_06eb: ldloc.s 21
					IL_06ed: blt IL_065a
				// end loop

				IL_06f2: ldloc.s 27
				IL_06f4: ldc.i4.1
				IL_06f5: add
				IL_06f6: stloc.s 27
				IL_06f8: ldloc.s 28
				IL_06fa: ldc.i4.1
				IL_06fb: add
				IL_06fc: stloc.s 28

				IL_06fe: ldloc.s 28
				IL_0700: ldc.i4.s 32
				IL_0702: blt IL_057f
			// end loop

			IL_0707: ldloc.s 25
			IL_0709: ldc.i4.1
			IL_070a: add
			IL_070b: stloc.s 25

			IL_070d: ldloc.s 25
			IL_070f: ldc.i4.s 32
			IL_0711: blt IL_055e
		// end loop

		IL_0716: ldc.i4.0
		IL_0717: stloc.s 22
		IL_0719: ldc.i4.0
		IL_071a: stloc.s 35
		IL_071c: br.s IL_0732
		// loop start (head: IL_0732)
			IL_071e: ldloc.s 22
			IL_0720: ldloc.s 15
			IL_0722: ldloc.s 35
			IL_0724: ldelem.u2
			IL_0725: call uint16 [System.Runtime]System.Math::Max(uint16, uint16)
			IL_072a: stloc.s 22
			IL_072c: ldloc.s 35
			IL_072e: ldc.i4.1
			IL_072f: add
			IL_0730: stloc.s 35

			IL_0732: ldloc.s 35
			IL_0734: ldloc.s 15
			IL_0736: ldlen
			IL_0737: conv.i4
			IL_0738: blt.s IL_071e
		// end loop

		IL_073a: ldarg.1
		IL_073b: ldc.i4.0
		IL_073c: ldelem.ref
		IL_073d: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapChunk [VintagestoryAPI]Vintagestory.API.Common.IWorldChunk::get_MapChunk()
		IL_0742: ldloc.s 22
		IL_0744: callvirt instance void [VintagestoryAPI]Vintagestory.API.Common.IMapChunk::set_YMax(uint16)
		IL_0749: ret
	} // end of method GenTerra::generate

	.method private hidebysig 
		instance class Vintagestory.ServerMods.LerpedWeightedIndex2DMap GetOrLoadLerpedLandformMap (
			class [VintagestoryAPI]Vintagestory.API.Common.IMapChunk mapchunk,
			int32 regionX,
			int32 regionZ
		) cil managed 
	{
		// Method begins at RVA 0x14110
		// Header size: 12
		// Code size: 102 (0x66)
		.maxstack 7
		.locals init (
			[0] class Vintagestory.ServerMods.LerpedWeightedIndex2DMap,
			[1] class [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D,
			[2] class Vintagestory.ServerMods.LerpedWeightedIndex2DMap
		)

		IL_0000: ldarg.0
		IL_0001: ldfld class [System.Collections]System.Collections.Generic.Dictionary`2<int32, class Vintagestory.ServerMods.LerpedWeightedIndex2DMap> Vintagestory.ServerMods.GenTerra::LandformMapByRegion
		IL_0006: ldarg.3
		IL_0007: ldarg.0
		IL_0008: ldfld int32 Vintagestory.ServerMods.GenTerra::regionMapSize
		IL_000d: mul
		IL_000e: ldarg.2
		IL_000f: add
		IL_0010: ldloca.s 0
		IL_0012: callvirt instance bool class [System.Collections]System.Collections.Generic.Dictionary`2<int32, class Vintagestory.ServerMods.LerpedWeightedIndex2DMap>::TryGetValue(!0, !1&)
		IL_0017: pop
		IL_0018: ldloc.0
		IL_0019: brfalse.s IL_001d

		IL_001b: ldloc.0
		IL_001c: ret

		IL_001d: ldarg.1
		IL_001e: callvirt instance class [VintagestoryAPI]Vintagestory.API.Common.IMapRegion [VintagestoryAPI]Vintagestory.API.Common.IMapChunk::get_MapRegion()
		IL_0023: callvirt instance class [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D [VintagestoryAPI]Vintagestory.API.Common.IMapRegion::get_LandformMap()
		IL_0028: stloc.1
		IL_0029: ldarg.0
		IL_002a: ldfld class [System.Collections]System.Collections.Generic.Dictionary`2<int32, class Vintagestory.ServerMods.LerpedWeightedIndex2DMap> Vintagestory.ServerMods.GenTerra::LandformMapByRegion
		IL_002f: ldarg.3
		IL_0030: ldarg.0
		IL_0031: ldfld int32 Vintagestory.ServerMods.GenTerra::regionMapSize
		IL_0036: mul
		IL_0037: ldarg.2
		IL_0038: add
		IL_0039: ldloc.1
		IL_003a: ldfld int32[] [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::Data
		IL_003f: ldloc.1
		IL_0040: ldfld int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::Size
		IL_0045: ldsfld int32 Vintagestory.ServerMods.TerraGenConfig::landFormSmoothingRadius
		IL_004a: ldloc.1
		IL_004b: ldfld int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::TopLeftPadding
		IL_0050: ldloc.1
		IL_0051: ldfld int32 [VintagestoryAPI]Vintagestory.API.Datastructures.IntDataMap2D::BottomRightPadding
		IL_0056: newobj instance void Vintagestory.ServerMods.LerpedWeightedIndex2DMap::.ctor(int32[], int32, int32, int32, int32)
		IL_005b: dup
		IL_005c: stloc.2
		IL_005d: callvirt instance void class [System.Collections]System.Collections.Generic.Dictionary`2<int32, class Vintagestory.ServerMods.LerpedWeightedIndex2DMap>::set_Item(!0, !1)
		IL_0062: ldloc.2
		IL_0063: stloc.0
		IL_0064: ldloc.0
		IL_0065: ret
	} // end of method GenTerra::GetOrLoadLerpedLandformMap

	.method private hidebysig 
		instance void GetInterpolatedOctaves (
			float32[] indices,
			[out] float64[]& amps,
			[out] float64[]& thresholds
		) cil managed 
	{
		// Method begins at RVA 0x14184
		// Header size: 12
		// Code size: 149 (0x95)
		.maxstack 3
		.locals init (
			[0] int32,
			[1] float64,
			[2] float64,
			[3] int32,
			[4] float32,
			[5] class Vintagestory.ServerMods.NoObf.LandformVariant
		)

		IL_0000: ldarg.2
		IL_0001: ldarg.0
		IL_0002: ldfld int32 Vintagestory.ServerMods.GenTerra::terrainGenOctaves
		IL_0007: newarr [System.Runtime]System.Double
		IL_000c: stind.ref
		IL_000d: ldarg.3
		IL_000e: ldarg.0
		IL_000f: ldfld int32 Vintagestory.ServerMods.GenTerra::terrainGenOctaves
		IL_0014: newarr [System.Runtime]System.Double
		IL_0019: stind.ref
		IL_001a: ldc.i4.0
		IL_001b: stloc.0
		IL_001c: br.s IL_008b
		// loop start (head: IL_008b)
			IL_001e: ldc.r8 0.0
			IL_0027: stloc.1
			IL_0028: ldc.r8 0.0
			IL_0031: stloc.2
			IL_0032: ldc.i4.0
			IL_0033: stloc.3
			IL_0034: br.s IL_0077
			// loop start (head: IL_0077)
				IL_0036: ldarg.1
				IL_0037: ldloc.3
				IL_0038: ldelem.r4
				IL_0039: stloc.s 4
				IL_003b: ldloc.s 4
				IL_003d: ldc.r4 0.0
				IL_0042: beq.s IL_0073

				IL_0044: ldarg.0
				IL_0045: ldfld class Vintagestory.ServerMods.NoObf.LandformsWorldProperty Vintagestory.ServerMods.GenTerra::landforms
				IL_004a: ldfld class Vintagestory.ServerMods.NoObf.LandformVariant[] Vintagestory.ServerMods.NoObf.LandformsWorldProperty::LandFormsByIndex
				IL_004f: ldloc.3
				IL_0050: ldelem.ref
				IL_0051: stloc.s 5
				IL_0053: ldloc.1
				IL_0054: ldloc.s 5
				IL_0056: ldfld float64[] Vintagestory.ServerMods.NoObf.LandformVariant::TerrainOctaves
				IL_005b: ldloc.0
				IL_005c: ldelem.r8
				IL_005d: ldloc.s 4
				IL_005f: conv.r8
				IL_0060: mul
				IL_0061: add
				IL_0062: stloc.1
				IL_0063: ldloc.2
				IL_0064: ldloc.s 5
				IL_0066: ldfld float64[] Vintagestory.ServerMods.NoObf.LandformVariant::TerrainOctaveThresholds
				IL_006b: ldloc.0
				IL_006c: ldelem.r8
				IL_006d: ldloc.s 4
				IL_006f: conv.r8
				IL_0070: mul
				IL_0071: add
				IL_0072: stloc.2

				IL_0073: ldloc.3
				IL_0074: ldc.i4.1
				IL_0075: add
				IL_0076: stloc.3

				IL_0077: ldloc.3
				IL_0078: ldarg.1
				IL_0079: ldlen
				IL_007a: conv.i4
				IL_007b: blt.s IL_0036
			// end loop

			IL_007d: ldarg.2
			IL_007e: ldind.ref
			IL_007f: ldloc.0
			IL_0080: ldloc.1
			IL_0081: stelem.r8
			IL_0082: ldarg.3
			IL_0083: ldind.ref
			IL_0084: ldloc.0
			IL_0085: ldloc.2
			IL_0086: stelem.r8
			IL_0087: ldloc.0
			IL_0088: ldc.i4.1
			IL_0089: add
			IL_008a: stloc.0

			IL_008b: ldloc.0
			IL_008c: ldarg.0
			IL_008d: ldfld int32 Vintagestory.ServerMods.GenTerra::terrainGenOctaves
			IL_0092: blt.s IL_001e
		// end loop

		IL_0094: ret
	} // end of method GenTerra::GetInterpolatedOctaves

	.method private hidebysig 
		instance void StartSampleDisplacedYThreshold (
			float32 distortedPosY,
			int32 mapSizeYm2,
			[out] int32& yBase
		) cil managed aggressiveinlining 
	{
		// Method begins at RVA 0x14225
		// Header size: 1
		// Code size: 18 (0x12)
		.maxstack 8

		IL_0000: ldarg.3
		IL_0001: ldarg.1
		IL_0002: conv.r8
		IL_0003: call float64 [System.Runtime]System.Math::Floor(float64)
		IL_0008: conv.i4
		IL_0009: ldc.i4.0
		IL_000a: ldarg.2
		IL_000b: call int32 [VintagestoryAPI]Vintagestory.API.MathTools.GameMath::Clamp(int32, int32, int32)
		IL_0010: stind.i4
		IL_0011: ret
	} // end of method GenTerra::StartSampleDisplacedYThreshold

	.method private hidebysig 
		instance float32 ContinueSampleDisplacedYThreshold (
			int32 yBase,
			float32 ySlide,
			float32[] thresholds
		) cil managed aggressiveinlining 
	{
		// Method begins at RVA 0x14238
		// Header size: 1
		// Code size: 15 (0xf)
		.maxstack 8

		IL_0000: ldarg.3
		IL_0001: ldarg.1
		IL_0002: ldelem.r4
		IL_0003: ldarg.3
		IL_0004: ldarg.1
		IL_0005: ldc.i4.1
		IL_0006: add
		IL_0007: ldelem.r4
		IL_0008: ldarg.2
		IL_0009: call float32 [VintagestoryAPI]Vintagestory.API.MathTools.GameMath::Lerp(float32, float32, float32)
		IL_000e: ret
	} // end of method GenTerra::ContinueSampleDisplacedYThreshold

	.method private hidebysig 
		instance float32 ComputeOceanAndUpheavalDistY (
			float32 upheavalStrength,
			float64 worldX,
			float64 worldZ,
			valuetype Vintagestory.ServerMods.GenTerra/VectorXZ distGeo
		) cil managed aggressiveinlining 
	{
		// Method begins at RVA 0x14248
		// Header size: 12
		// Code size: 79 (0x4f)
		.maxstack 4
		.locals init (
			[0] float32,
			[1] float32
		)

		IL_0000: ldarg.0
		IL_0001: ldfld class [VintagestoryAPI]Vintagestory.API.MathTools.NormalizedSimplexNoise Vintagestory.ServerMods.GenTerra::geoUpheavalNoise
		IL_0006: ldarg.2
		IL_0007: ldarg.s distGeo
		IL_0009: ldfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::X
		IL_000e: add
		IL_000f: ldc.r8 400
		IL_0018: div
		IL_0019: ldarg.3
		IL_001a: ldarg.s distGeo
		IL_001c: ldfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::Z
		IL_0021: add
		IL_0022: ldc.r8 400
		IL_002b: div
		IL_002c: callvirt instance float64 [VintagestoryAPI]Vintagestory.API.MathTools.NormalizedSimplexNoise::Noise(float64, float64)
		IL_0031: conv.r4
		IL_0032: ldc.r4 0.9
		IL_0037: mul
		IL_0038: stloc.0
		IL_0039: ldc.r4 0.0
		IL_003e: ldc.r4 0.5
		IL_0043: ldloc.0
		IL_0044: sub
		IL_0045: call float32 [System.Runtime]System.Math::Min(float32, float32)
		IL_004a: stloc.1
		IL_004b: ldarg.1
		IL_004c: ldloc.1
		IL_004d: mul
		IL_004e: ret
	} // end of method GenTerra::ComputeOceanAndUpheavalDistY

	.method private hidebysig 
		instance void ComputeGeoUpheavalTaper (
			float64 posY,
			float64 distY,
			float64 taperThreshold,
			float64 geoUpheavalAmplitude,
			float64 mapSizeY,
			float64& threshold
		) cil managed aggressiveinlining 
	{
		// Method begins at RVA 0x142a4
		// Header size: 12
		// Code size: 57 (0x39)
		.maxstack 5
		.locals init (
			[0] float64,
			[1] float64
		)

		IL_0000: ldarg.1
		IL_0001: ldarg.3
		IL_0002: ble.un.s IL_0038

		IL_0004: ldarg.2
		IL_0005: ldc.r8 -2
		IL_000e: bge.un.s IL_0038

		IL_0010: ldarg.2
		IL_0011: neg
		IL_0012: ldarg.1
		IL_0013: ldarg.s mapSizeY
		IL_0015: sub
		IL_0016: ldarg.1
		IL_0017: call float64 [VintagestoryAPI]Vintagestory.API.MathTools.GameMath::Clamp(float64, float64, float64)
		IL_001c: stloc.0
		IL_001d: ldarg.1
		IL_001e: ldarg.3
		IL_001f: sub
		IL_0020: stloc.1
		IL_0021: ldarg.s threshold
		IL_0023: ldarg.s threshold
		IL_0025: ldind.r8
		IL_0026: ldloc.1
		IL_0027: ldloc.0
		IL_0028: mul
		IL_0029: ldc.r8 40
		IL_0032: ldarg.s geoUpheavalAmplitude
		IL_0034: mul
		IL_0035: div
		IL_0036: add
		IL_0037: stind.r8

		IL_0038: ret
	} // end of method GenTerra::ComputeGeoUpheavalTaper

	.method private hidebysig 
		instance valuetype Vintagestory.ServerMods.GenTerra/VectorXZ NewDistortionNoise (
			float64 worldX,
			float64 worldZ
		) cil managed 
	{
		// Method begins at RVA 0x142ec
		// Header size: 12
		// Code size: 74 (0x4a)
		.maxstack 6
		.locals init (
			[0] float64,
			[1] float64,
			[2] float64,
			[3] float64,
			[4] valuetype Vintagestory.ServerMods.GenTerra/VectorXZ
		)

		IL_0000: ldarg.1
		IL_0001: ldc.r8 400
		IL_000a: div
		IL_000b: stloc.0
		IL_000c: ldarg.2
		IL_000d: ldc.r8 400
		IL_0016: div
		IL_0017: stloc.1
		IL_0018: ldarg.0
		IL_0019: ldfld class [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise Vintagestory.ServerMods.GenTerra::distort2dx
		IL_001e: ldarg.0
		IL_001f: ldfld class [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise Vintagestory.ServerMods.GenTerra::distort2dz
		IL_0024: ldloc.0
		IL_0025: ldloc.1
		IL_0026: ldloca.s 2
		IL_0028: ldloca.s 3
		IL_002a: call void [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise::NoiseFairWarpVector(class [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise, class [VintagestoryAPI]Vintagestory.API.MathTools.SimplexNoise, float64, float64, float64&, float64&)
		IL_002f: ldloca.s 4
		IL_0031: initobj Vintagestory.ServerMods.GenTerra/VectorXZ
		IL_0037: ldloca.s 4
		IL_0039: ldloc.2
		IL_003a: stfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::X
		IL_003f: ldloca.s 4
		IL_0041: ldloc.3
		IL_0042: stfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::Z
		IL_0047: ldloc.s 4
		IL_0049: ret
	} // end of method GenTerra::NewDistortionNoise

	.method private hidebysig 
		instance valuetype Vintagestory.ServerMods.GenTerra/VectorXZ ApplyIsotropicDistortionThreshold (
			valuetype Vintagestory.ServerMods.GenTerra/VectorXZ dist,
			float64 threshold,
			float64 maximum
		) cil managed aggressiveinlining 
	{
		// Method begins at RVA 0x14344
		// Header size: 12
		// Code size: 105 (0x69)
		.maxstack 4
		.locals init (
			[0] float64,
			[1] float64,
			[2] float64,
			[3] float64,
			[4] float64,
			[5] float64
		)

		IL_0000: ldarg.1
		IL_0001: ldfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::X
		IL_0006: ldarg.1
		IL_0007: ldfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::X
		IL_000c: mul
		IL_000d: ldarg.1
		IL_000e: ldfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::Z
		IL_0013: ldarg.1
		IL_0014: ldfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::Z
		IL_0019: mul
		IL_001a: add
		IL_001b: stloc.0
		IL_001c: ldarg.2
		IL_001d: ldarg.2
		IL_001e: mul
		IL_001f: stloc.1
		IL_0020: ldloc.0
		IL_0021: ldloc.1
		IL_0022: bgt.un.s IL_0040

		IL_0024: ldarga.s dist
		IL_0026: ldarga.s dist
		IL_0028: ldc.r8 0.0
		IL_0031: dup
		IL_0032: stloc.2
		IL_0033: stfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::Z
		IL_0038: ldloc.2
		IL_0039: stfld float64 Vintagestory.ServerMods.GenTerra/VectorXZ::X
		IL_003e: br.s IL_0067

		IL_0040: ldloc.0
		IL_0041: ldloc.1
		IL_0042: sub
		IL_0043: ldloc.0
		IL_0044: div
		IL_0045: ldarg.3
		IL_0046: ldarg.3
		IL_0047: mul
		IL_0048: dup
		IL_0049: ldloc.1
		IL_004a: sub
		IL_004b: div
		IL_004c: stloc.3
		IL_004d: ldloc.3
		IL_004e: mul
		IL_004f: dup
		IL_0050: mul
		IL_0051: ldarg.3
		IL_0052: ldarg.2
		IL_0053: sub
		IL_0054: stloc.s 4
		IL_0056: ldloc.s 4
		IL_0058: ldarg.3
		IL_0059: div
		IL_005a: mul
		IL_005b: stloc.s 5
		IL_005d: ldarg.1
		IL_005e: ldloc.s 5
		IL_0060: call valuetype Vintagestory.ServerMods.GenTerra/VectorXZ Vintagestory.ServerMods.GenTerra/VectorXZ::op_Multiply(valuetype Vintagestory.ServerMods.GenTerra/VectorXZ, float64)
		IL_0065: starg.s dist

		IL_0067: ldarg.1
		IL_0068: ret
	} // end of method GenTerra::ApplyIsotropicDistortionThreshold

	.method private hidebysig 
		instance int32 ChunkIndex3d (
			int32 x,
			int32 y,
			int32 z
		) cil managed aggressiveinlining 
	{
		// Method begins at RVA 0x143b9
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.2
		IL_0001: ldc.i4.s 32
		IL_0003: mul
		IL_0004: ldarg.3
		IL_0005: add
		IL_0006: ldc.i4.s 32
		IL_0008: mul
		IL_0009: ldarg.1
		IL_000a: add
		IL_000b: ret
	} // end of method GenTerra::ChunkIndex3d

	.method private hidebysig 
		instance int32 ChunkIndex2d (
			int32 x,
			int32 z
		) cil managed aggressiveinlining 
	{
		// Method begins at RVA 0x143c6
		// Header size: 1
		// Code size: 7 (0x7)
		.maxstack 8

		IL_0000: ldarg.2
		IL_0001: ldc.i4.s 32
		IL_0003: mul
		IL_0004: ldarg.1
		IL_0005: add
		IL_0006: ret
	} // end of method GenTerra::ChunkIndex2d

	.method public hidebysig specialname rtspecialname 
		instance void .ctor () cil managed 
	{
		// Method begins at RVA 0x143ce
		// Header size: 1
		// Code size: 28 (0x1c)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldc.i4.s 10
		IL_0003: newobj instance void class [System.Collections]System.Collections.Generic.Dictionary`2<int32, class Vintagestory.ServerMods.LerpedWeightedIndex2DMap>::.ctor(int32)
		IL_0008: stfld class [System.Collections]System.Collections.Generic.Dictionary`2<int32, class Vintagestory.ServerMods.LerpedWeightedIndex2DMap> Vintagestory.ServerMods.GenTerra::LandformMapByRegion
		IL_000d: ldarg.0
		IL_000e: ldc.i4.s 9
		IL_0010: stfld int32 Vintagestory.ServerMods.GenTerra::terrainGenOctaves
		IL_0015: ldarg.0
		IL_0016: call instance void Vintagestory.ServerMods.ModStdWorldGen::.ctor()
		IL_001b: ret
	} // end of method GenTerra::.ctor

	.method private hidebysig 
		instance valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData '<initWorldGen>b__30_0' () cil managed 
	{
		.custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Method begins at RVA 0x143ec
		// Header size: 12
		// Code size: 174 (0xae)
		.maxstack 2
		.locals init (
			[0] valuetype Vintagestory.ServerMods.GenTerra/ThreadLocalTempData
		)

		IL_0000: ldloca.s 0
		IL_0002: initobj Vintagestory.ServerMods.GenTerra/ThreadLocalTempData
		IL_0008: ldloca.s 0
		IL_000a: ldarg.0
		IL_000b: ldfld int32 Vintagestory.ServerMods.GenTerra::terrainGenOctaves
		IL_0010: newarr [System.Runtime]System.Double
		IL_0015: stfld float64[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LerpedAmplitudes
		IL_001a: ldloca.s 0
		IL_001c: ldarg.0
		IL_001d: ldfld int32 Vintagestory.ServerMods.GenTerra::terrainGenOctaves
		IL_0022: newarr [System.Runtime]System.Double
		IL_0027: stfld float64[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LerpedThresholds
		IL_002c: ldloca.s 0
		IL_002e: ldsfld class Vintagestory.ServerMods.NoObf.LandformsWorldProperty Vintagestory.ServerMods.NoiseLandforms::landforms
		IL_0033: ldfld class Vintagestory.ServerMods.NoObf.LandformVariant[] Vintagestory.ServerMods.NoObf.LandformsWorldProperty::LandFormsByIndex
		IL_0038: ldlen
		IL_0039: conv.i4
		IL_003a: newarr [System.Runtime]System.Single
		IL_003f: stfld float32[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::landformWeights
		IL_0044: ldloca.s 0
		IL_0046: ldarg.0
		IL_0047: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_004c: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_0051: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeY()
		IL_0056: newarr [System.Runtime]System.Boolean
		IL_005b: stfld bool[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LocalLayerFullySolid
		IL_0060: ldloca.s 0
		IL_0062: ldarg.0
		IL_0063: ldfld class [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI Vintagestory.ServerMods.GenTerra::api
		IL_0068: callvirt instance class [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI [VintagestoryAPI]Vintagestory.API.Server.ICoreServerAPI::get_WorldManager()
		IL_006d: callvirt instance int32 [VintagestoryAPI]Vintagestory.API.Server.IWorldManagerAPI::get_MapSizeY()
		IL_0072: newarr [System.Runtime]System.Boolean
		IL_0077: stfld bool[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LocalLayerFullyEmpty
		IL_007c: ldloca.s 0
		IL_007e: ldsfld class Vintagestory.ServerMods.NoObf.LandformsWorldProperty Vintagestory.ServerMods.NoiseLandforms::landforms
		IL_0083: ldfld class Vintagestory.ServerMods.NoObf.LandformVariant[] Vintagestory.ServerMods.NoObf.LandformsWorldProperty::LandFormsByIndex
		IL_0088: ldlen
		IL_0089: conv.i4
		IL_008a: newarr [System.Runtime]System.Int32
		IL_008f: stfld int32[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LandformNzIndices
		IL_0094: ldloca.s 0
		IL_0096: ldsfld class Vintagestory.ServerMods.NoObf.LandformsWorldProperty Vintagestory.ServerMods.NoiseLandforms::landforms
		IL_009b: ldfld class Vintagestory.ServerMods.NoObf.LandformVariant[] Vintagestory.ServerMods.NoObf.LandformsWorldProperty::LandFormsByIndex
		IL_00a0: ldlen
		IL_00a1: conv.i4
		IL_00a2: newarr [System.Runtime]System.Single
		IL_00a7: stfld float32[] Vintagestory.ServerMods.GenTerra/ThreadLocalTempData::LandformNzWeights
		IL_00ac: ldloc.0
		IL_00ad: ret
	} // end of method GenTerra::'<initWorldGen>b__30_0'

} // end of class Vintagestory.ServerMods.GenTerra
