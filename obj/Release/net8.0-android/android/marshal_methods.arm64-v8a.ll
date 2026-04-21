; ModuleID = 'marshal_methods.arm64-v8a.ll'
source_filename = "marshal_methods.arm64-v8a.ll"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
target triple = "aarch64-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [146 x ptr] zeroinitializer, align 8

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [292 x i64] [
	i64 98382396393917666, ; 0: Microsoft.Extensions.Primitives.dll => 0x15d8644ad360ce2 => 58
	i64 120698629574877762, ; 1: Mono.Android => 0x1accec39cafe242 => 145
	i64 131669012237370309, ; 2: Microsoft.Maui.Essentials.dll => 0x1d3c844de55c3c5 => 63
	i64 196720943101637631, ; 3: System.Linq.Expressions.dll => 0x2bae4a7cd73f3ff => 115
	i64 210515253464952879, ; 4: Xamarin.AndroidX.Collection.dll => 0x2ebe681f694702f => 75
	i64 232391251801502327, ; 5: Xamarin.AndroidX.SavedState.dll => 0x3399e9cbc897277 => 92
	i64 545109961164950392, ; 6: fi/Microsoft.Maui.Controls.resources.dll => 0x7909e9f1ec38b78 => 7
	i64 683390398661839228, ; 7: Microsoft.Extensions.FileProviders.Embedded => 0x97be3f26326c97c => 49
	i64 750875890346172408, ; 8: System.Threading.Thread => 0xa6ba5a4da7d1ff8 => 136
	i64 799765834175365804, ; 9: System.ComponentModel.dll => 0xb1956c9f18442ac => 108
	i64 849051935479314978, ; 10: hi/Microsoft.Maui.Controls.resources.dll => 0xbc8703ca21a3a22 => 10
	i64 870603111519317375, ; 11: SQLitePCLRaw.lib.e_sqlite3.android => 0xc1500ead2756d7f => 69
	i64 872800313462103108, ; 12: Xamarin.AndroidX.DrawerLayout => 0xc1ccf42c3c21c44 => 80
	i64 1120440138749646132, ; 13: Xamarin.Google.Android.Material.dll => 0xf8c9a5eae431534 => 97
	i64 1121665720830085036, ; 14: nb/Microsoft.Maui.Controls.resources.dll => 0xf90f507becf47ac => 18
	i64 1301485588176585670, ; 15: SQLitePCLRaw.core => 0x120fce3f338e43c6 => 68
	i64 1369545283391376210, ; 16: Xamarin.AndroidX.Navigation.Fragment.dll => 0x13019a2dd85acb52 => 88
	i64 1404195534211153682, ; 17: System.IO.FileSystem.Watcher.dll => 0x137cb4660bd87f12 => 114
	i64 1476839205573959279, ; 18: System.Net.Primitives.dll => 0x147ec96ece9b1e6f => 120
	i64 1486715745332614827, ; 19: Microsoft.Maui.Controls.dll => 0x14a1e017ea87d6ab => 60
	i64 1513467482682125403, ; 20: Mono.Android.Runtime => 0x1500eaa8245f6c5b => 144
	i64 1518315023656898250, ; 21: SQLitePCLRaw.provider.e_sqlite3 => 0x151223783a354eca => 70
	i64 1537168428375924959, ; 22: System.Threading.Thread.dll => 0x15551e8a954ae0df => 136
	i64 1556147632182429976, ; 23: ko/Microsoft.Maui.Controls.resources.dll => 0x15988c06d24c8918 => 16
	i64 1624659445732251991, ; 24: Xamarin.AndroidX.AppCompat.AppCompatResources.dll => 0x168bf32877da9957 => 73
	i64 1628611045998245443, ; 25: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll => 0x1699fd1e1a00b643 => 85
	i64 1743969030606105336, ; 26: System.Memory.dll => 0x1833d297e88f2af8 => 117
	i64 1767386781656293639, ; 27: System.Private.Uri.dll => 0x188704e9f5582107 => 124
	i64 1776954265264967804, ; 28: Microsoft.JSInterop.dll => 0x18a9027d533bd07c => 59
	i64 1795316252682057001, ; 29: Xamarin.AndroidX.AppCompat.dll => 0x18ea3e9eac997529 => 72
	i64 1825687700144851180, ; 30: System.Runtime.InteropServices.RuntimeInformation.dll => 0x1956254a55ef08ec => 127
	i64 1835311033149317475, ; 31: es\Microsoft.Maui.Controls.resources => 0x197855a927386163 => 6
	i64 1836611346387731153, ; 32: Xamarin.AndroidX.SavedState => 0x197cf449ebe482d1 => 92
	i64 1875417405349196092, ; 33: System.Drawing.Primitives => 0x1a06d2319b6c713c => 111
	i64 1881198190668717030, ; 34: tr\Microsoft.Maui.Controls.resources => 0x1a1b5bc992ea9be6 => 28
	i64 1920760634179481754, ; 35: Microsoft.Maui.Controls.Xaml => 0x1aa7e99ec2d2709a => 61
	i64 1959996714666907089, ; 36: tr/Microsoft.Maui.Controls.resources.dll => 0x1b334ea0a2a755d1 => 28
	i64 1981742497975770890, ; 37: Xamarin.AndroidX.Lifecycle.ViewModel.dll => 0x1b80904d5c241f0a => 84
	i64 1983698669889758782, ; 38: cs/Microsoft.Maui.Controls.resources.dll => 0x1b87836e2031a63e => 2
	i64 2019660174692588140, ; 39: pl/Microsoft.Maui.Controls.resources.dll => 0x1c07463a6f8e1a6c => 20
	i64 2102659300918482391, ; 40: System.Drawing.Primitives.dll => 0x1d2e257e6aead5d7 => 111
	i64 2262844636196693701, ; 41: Xamarin.AndroidX.DrawerLayout.dll => 0x1f673d352266e6c5 => 80
	i64 2287834202362508563, ; 42: System.Collections.Concurrent => 0x1fc00515e8ce7513 => 101
	i64 2295368378960711535, ; 43: Microsoft.AspNetCore.Components.WebView.Maui.dll => 0x1fdac961189e0f6f => 40
	i64 2302323944321350744, ; 44: ru/Microsoft.Maui.Controls.resources.dll => 0x1ff37f6ddb267c58 => 24
	i64 2329709569556905518, ; 45: Xamarin.AndroidX.Lifecycle.LiveData.Core.dll => 0x2054ca829b447e2e => 83
	i64 2335503487726329082, ; 46: System.Text.Encodings.Web => 0x2069600c4d9d1cfa => 133
	i64 2470498323731680442, ; 47: Xamarin.AndroidX.CoordinatorLayout => 0x2248f922dc398cba => 76
	i64 2497223385847772520, ; 48: System.Runtime => 0x22a7eb7046413568 => 131
	i64 2547086958574651984, ; 49: Xamarin.AndroidX.Activity.dll => 0x2359121801df4a50 => 71
	i64 2602673633151553063, ; 50: th\Microsoft.Maui.Controls.resources => 0x241e8de13a460e27 => 27
	i64 2656907746661064104, ; 51: Microsoft.Extensions.DependencyInjection => 0x24df3b84c8b75da8 => 43
	i64 2662981627730767622, ; 52: cs\Microsoft.Maui.Controls.resources => 0x24f4cfae6c48af06 => 2
	i64 2781169761569919449, ; 53: Microsoft.JSInterop => 0x2698b329b26ed1d9 => 59
	i64 2878029403769378817, ; 54: HealthandLife-App => 0x27f0d07e88cd9801 => 100
	i64 2895129759130297543, ; 55: fi\Microsoft.Maui.Controls.resources => 0x282d912d479fa4c7 => 7
	i64 3017704767998173186, ; 56: Xamarin.Google.Android.Material => 0x29e10a7f7d88a002 => 97
	i64 3289520064315143713, ; 57: Xamarin.AndroidX.Lifecycle.Common => 0x2da6b911e3063621 => 82
	i64 3311221304742556517, ; 58: System.Numerics.Vectors.dll => 0x2df3d23ba9e2b365 => 122
	i64 3325875462027654285, ; 59: System.Runtime.Numerics => 0x2e27e21c8958b48d => 130
	i64 3344514922410554693, ; 60: Xamarin.KotlinX.Coroutines.Core.Jvm => 0x2e6a1a9a18463545 => 99
	i64 3396143930648122816, ; 61: Microsoft.Extensions.FileProviders.Abstractions => 0x2f2186e9506155c0 => 47
	i64 3429672777697402584, ; 62: Microsoft.Maui.Essentials => 0x2f98a5385a7b1ed8 => 63
	i64 3494946837667399002, ; 63: Microsoft.Extensions.Configuration => 0x30808ba1c00a455a => 41
	i64 3522470458906976663, ; 64: Xamarin.AndroidX.SwipeRefreshLayout => 0x30e2543832f52197 => 93
	i64 3551103847008531295, ; 65: System.Private.CoreLib.dll => 0x31480e226177735f => 142
	i64 3567343442040498961, ; 66: pt\Microsoft.Maui.Controls.resources => 0x3181bff5bea4ab11 => 22
	i64 3571415421602489686, ; 67: System.Runtime.dll => 0x319037675df7e556 => 131
	i64 3638003163729360188, ; 68: Microsoft.Extensions.Configuration.Abstractions => 0x327cc89a39d5f53c => 42
	i64 3647754201059316852, ; 69: System.Xml.ReaderWriter => 0x329f6d1e86145474 => 139
	i64 3655542548057982301, ; 70: Microsoft.Extensions.Configuration.dll => 0x32bb18945e52855d => 41
	i64 3716579019761409177, ; 71: netstandard.dll => 0x3393f0ed5c8c5c99 => 141
	i64 3727469159507183293, ; 72: Xamarin.AndroidX.RecyclerView => 0x33baa1739ba646bd => 91
	i64 3753897248517198740, ; 73: Microsoft.AspNetCore.Components.WebView.dll => 0x341885a8952f1394 => 39
	i64 3869221888984012293, ; 74: Microsoft.Extensions.Logging.dll => 0x35b23cceda0ed605 => 55
	i64 3889433610606858880, ; 75: Microsoft.Extensions.FileProviders.Physical.dll => 0x35fa0b4301afd280 => 50
	i64 3890352374528606784, ; 76: Microsoft.Maui.Controls.Xaml.dll => 0x35fd4edf66e00240 => 61
	i64 3933965368022646939, ; 77: System.Net.Requests => 0x369840a8bfadc09b => 121
	i64 3966267475168208030, ; 78: System.Memory => 0x370b03412596249e => 117
	i64 4073500526318903918, ; 79: System.Private.Xml.dll => 0x3887fb25779ae26e => 126
	i64 4120493066591692148, ; 80: zh-Hant\Microsoft.Maui.Controls.resources => 0x392eee9cdda86574 => 33
	i64 4154383907710350974, ; 81: System.ComponentModel => 0x39a7562737acb67e => 108
	i64 4187479170553454871, ; 82: System.Linq.Expressions => 0x3a1cea1e912fa117 => 115
	i64 4205801962323029395, ; 83: System.ComponentModel.TypeConverter => 0x3a5e0299f7e7ad93 => 107
	i64 4337444564132831293, ; 84: SQLitePCLRaw.batteries_v2.dll => 0x3c31b2d9ae16203d => 67
	i64 4356591372459378815, ; 85: vi/Microsoft.Maui.Controls.resources.dll => 0x3c75b8c562f9087f => 30
	i64 4384840217421645357, ; 86: Microsoft.AspNetCore.Components.Forms => 0x3cda14f22443862d => 37
	i64 4636684751163556186, ; 87: Xamarin.AndroidX.VersionedParcelable.dll => 0x4058d0370893015a => 94
	i64 4657212095206026001, ; 88: Microsoft.Extensions.Http.dll => 0x40a1bdb9c2686b11 => 52
	i64 4672453897036726049, ; 89: System.IO.FileSystem.Watcher => 0x40d7e4104a437f21 => 114
	i64 4679594760078841447, ; 90: ar/Microsoft.Maui.Controls.resources.dll => 0x40f142a407475667 => 0
	i64 4743821336939966868, ; 91: System.ComponentModel.Annotations => 0x41d5705f4239b194 => 105
	i64 4794310189461587505, ; 92: Xamarin.AndroidX.Activity => 0x4288cfb749e4c631 => 71
	i64 4795410492532947900, ; 93: Xamarin.AndroidX.SwipeRefreshLayout.dll => 0x428cb86f8f9b7bbc => 93
	i64 4853321196694829351, ; 94: System.Runtime.Loader.dll => 0x435a75ea15de7927 => 129
	i64 4984589564328971462, ; 95: FluentValidation => 0x452cd1cc9cf28cc6 => 35
	i64 5197073077358930460, ; 96: Microsoft.AspNetCore.Components.Web.dll => 0x481fb66db7b9aa1c => 38
	i64 5290786973231294105, ; 97: System.Runtime.Loader => 0x496ca6b869b72699 => 129
	i64 5404556524862317797, ; 98: FluentValidation.dll => 0x4b00d78658f024e5 => 35
	i64 5423376490970181369, ; 99: System.Runtime.InteropServices.RuntimeInformation => 0x4b43b42f2b7b6ef9 => 127
	i64 5471532531798518949, ; 100: sv\Microsoft.Maui.Controls.resources => 0x4beec9d926d82ca5 => 26
	i64 5522859530602327440, ; 101: uk\Microsoft.Maui.Controls.resources => 0x4ca5237b51eead90 => 29
	i64 5570799893513421663, ; 102: System.IO.Compression.Brotli => 0x4d4f74fcdfa6c35f => 112
	i64 5573260873512690141, ; 103: System.Security.Cryptography.dll => 0x4d58333c6e4ea1dd => 132
	i64 5692067934154308417, ; 104: Xamarin.AndroidX.ViewPager2.dll => 0x4efe49a0d4a8bb41 => 96
	i64 5741990095351817038, ; 105: Microsoft.Extensions.Localization.Abstractions.dll => 0x4fafa591c141a34e => 54
	i64 6010974535988770325, ; 106: Microsoft.Extensions.Diagnostics.dll => 0x536b457e33877615 => 45
	i64 6068057819846744445, ; 107: ro/Microsoft.Maui.Controls.resources.dll => 0x5436126fec7f197d => 23
	i64 6183170893902868313, ; 108: SQLitePCLRaw.batteries_v2 => 0x55cf092b0c9d6f59 => 67
	i64 6200764641006662125, ; 109: ro\Microsoft.Maui.Controls.resources => 0x560d8a96830131ed => 23
	i64 6222399776351216807, ; 110: System.Text.Json.dll => 0x565a67a0ffe264a7 => 134
	i64 6357457916754632952, ; 111: _Microsoft.Android.Resource.Designer => 0x583a3a4ac2a7a0f8 => 34
	i64 6401687960814735282, ; 112: Xamarin.AndroidX.Lifecycle.LiveData.Core => 0x58d75d486341cfb2 => 83
	i64 6478287442656530074, ; 113: hr\Microsoft.Maui.Controls.resources => 0x59e7801b0c6a8e9a => 11
	i64 6548213210057960872, ; 114: Xamarin.AndroidX.CustomView.dll => 0x5adfed387b066da8 => 79
	i64 6560151584539558821, ; 115: Microsoft.Extensions.Options => 0x5b0a571be53243a5 => 57
	i64 6743165466166707109, ; 116: nl\Microsoft.Maui.Controls.resources => 0x5d948943c08c43a5 => 19
	i64 6777482997383978746, ; 117: pt/Microsoft.Maui.Controls.resources.dll => 0x5e0e74e0a2525efa => 22
	i64 6876862101832370452, ; 118: System.Xml.Linq => 0x5f6f85a57d108914 => 138
	i64 6894844156784520562, ; 119: System.Numerics.Vectors => 0x5faf683aead1ad72 => 122
	i64 6920570528939222495, ; 120: Microsoft.AspNetCore.Components.WebView => 0x600ace3ab475a5df => 39
	i64 7083547580668757502, ; 121: System.Private.Xml.Linq.dll => 0x624dd0fe8f56c5fe => 125
	i64 7220009545223068405, ; 122: sv/Microsoft.Maui.Controls.resources.dll => 0x6432a06d99f35af5 => 26
	i64 7270811800166795866, ; 123: System.Linq => 0x64e71ccf51a90a5a => 116
	i64 7377312882064240630, ; 124: System.ComponentModel.TypeConverter.dll => 0x66617afac45a2ff6 => 107
	i64 7488575175965059935, ; 125: System.Xml.Linq.dll => 0x67ecc3724534ab5f => 138
	i64 7489048572193775167, ; 126: System.ObjectModel => 0x67ee71ff6b419e3f => 123
	i64 7654504624184590948, ; 127: System.Net.Http => 0x6a3a4366801b8264 => 119
	i64 7708790323521193081, ; 128: ms/Microsoft.Maui.Controls.resources.dll => 0x6afb1ff4d1730479 => 17
	i64 7714652370974252055, ; 129: System.Private.CoreLib => 0x6b0ff375198b9c17 => 142
	i64 7735352534559001595, ; 130: Xamarin.Kotlin.StdLib.dll => 0x6b597e2582ce8bfb => 98
	i64 7836164640616011524, ; 131: Xamarin.AndroidX.AppCompat.AppCompatResources => 0x6cbfa6390d64d704 => 73
	i64 7919757340696389605, ; 132: Microsoft.Extensions.Diagnostics.Abstractions => 0x6de8a157378027e5 => 46
	i64 7939716343021325499, ; 133: MudBlazor.dll => 0x6e2f89f293264cbb => 65
	i64 8014722069583580780, ; 134: Microsoft.AspNetCore.Components.Forms.dll => 0x6f3a03422b034e6c => 37
	i64 8064050204834738623, ; 135: System.Collections.dll => 0x6fe942efa61731bf => 104
	i64 8083354569033831015, ; 136: Xamarin.AndroidX.Lifecycle.Common.dll => 0x702dd82730cad267 => 82
	i64 8085230611270010360, ; 137: System.Net.Http.Json.dll => 0x703482674fdd05f8 => 118
	i64 8087206902342787202, ; 138: System.Diagnostics.DiagnosticSource => 0x703b87d46f3aa082 => 110
	i64 8167236081217502503, ; 139: Java.Interop.dll => 0x7157d9f1a9b8fd27 => 143
	i64 8185542183669246576, ; 140: System.Collections => 0x7198e33f4794aa70 => 104
	i64 8246048515196606205, ; 141: Microsoft.Maui.Graphics.dll => 0x726fd96f64ee56fd => 64
	i64 8299651279708500471, ; 142: HealthandLife-App.dll => 0x732e48dd8ea431f7 => 100
	i64 8368701292315763008, ; 143: System.Security.Cryptography => 0x7423997c6fd56140 => 132
	i64 8400357532724379117, ; 144: Xamarin.AndroidX.Navigation.UI.dll => 0x749410ab44503ded => 90
	i64 8518412311883997971, ; 145: System.Collections.Immutable => 0x76377add7c28e313 => 102
	i64 8563666267364444763, ; 146: System.Private.Uri => 0x76d841191140ca5b => 124
	i64 8614108721271900878, ; 147: pt-BR/Microsoft.Maui.Controls.resources.dll => 0x778b763e14018ace => 21
	i64 8626175481042262068, ; 148: Java.Interop => 0x77b654e585b55834 => 143
	i64 8639588376636138208, ; 149: Xamarin.AndroidX.Navigation.Runtime => 0x77e5fbdaa2fda2e0 => 89
	i64 8677882282824630478, ; 150: pt-BR\Microsoft.Maui.Controls.resources => 0x786e07f5766b00ce => 21
	i64 8725526185868997716, ; 151: System.Diagnostics.DiagnosticSource.dll => 0x79174bd613173454 => 110
	i64 8816904670177563593, ; 152: Microsoft.Extensions.Diagnostics => 0x7a5bf015646a93c9 => 45
	i64 9045785047181495996, ; 153: zh-HK\Microsoft.Maui.Controls.resources => 0x7d891592e3cb0ebc => 31
	i64 9312692141327339315, ; 154: Xamarin.AndroidX.ViewPager2 => 0x813d54296a634f33 => 96
	i64 9324707631942237306, ; 155: Xamarin.AndroidX.AppCompat => 0x8168042fd44a7c7a => 72
	i64 9659729154652888475, ; 156: System.Text.RegularExpressions => 0x860e407c9991dd9b => 135
	i64 9678050649315576968, ; 157: Xamarin.AndroidX.CoordinatorLayout.dll => 0x864f57c9feb18c88 => 76
	i64 9702891218465930390, ; 158: System.Collections.NonGeneric.dll => 0x86a79827b2eb3c96 => 103
	i64 9808709177481450983, ; 159: Mono.Android.dll => 0x881f890734e555e7 => 145
	i64 9956195530459977388, ; 160: Microsoft.Maui => 0x8a2b8315b36616ac => 62
	i64 9991543690424095600, ; 161: es/Microsoft.Maui.Controls.resources.dll => 0x8aa9180c89861370 => 6
	i64 10038780035334861115, ; 162: System.Net.Http.dll => 0x8b50e941206af13b => 119
	i64 10051358222726253779, ; 163: System.Private.Xml => 0x8b7d990c97ccccd3 => 126
	i64 10092835686693276772, ; 164: Microsoft.Maui.Controls => 0x8c10f49539bd0c64 => 60
	i64 10143853363526200146, ; 165: da\Microsoft.Maui.Controls.resources => 0x8cc634e3c2a16b52 => 3
	i64 10229024438826829339, ; 166: Xamarin.AndroidX.CustomView => 0x8df4cb880b10061b => 79
	i64 10406448008575299332, ; 167: Xamarin.KotlinX.Coroutines.Core.Jvm.dll => 0x906b2153fcb3af04 => 99
	i64 10430153318873392755, ; 168: Xamarin.AndroidX.Core => 0x90bf592ea44f6673 => 77
	i64 10506226065143327199, ; 169: ca\Microsoft.Maui.Controls.resources => 0x91cd9cf11ed169df => 1
	i64 10734191584620811116, ; 170: Microsoft.Extensions.FileProviders.Embedded.dll => 0x94f7825fc04f936c => 49
	i64 10785150219063592792, ; 171: System.Net.Primitives => 0x95ac8cfb68830758 => 120
	i64 11002576679268595294, ; 172: Microsoft.Extensions.Logging.Abstractions => 0x98b1013215cd365e => 56
	i64 11009005086950030778, ; 173: Microsoft.Maui.dll => 0x98c7d7cc621ffdba => 62
	i64 11051904132540108364, ; 174: Microsoft.Extensions.FileProviders.Composite.dll => 0x99604040c7b98e4c => 48
	i64 11103970607964515343, ; 175: hu\Microsoft.Maui.Controls.resources => 0x9a193a6fc41a6c0f => 12
	i64 11162124722117608902, ; 176: Xamarin.AndroidX.ViewPager => 0x9ae7d54b986d05c6 => 95
	i64 11218356222449480316, ; 177: Microsoft.AspNetCore.Components => 0x9baf9b8c02e4f27c => 36
	i64 11220793807500858938, ; 178: ja\Microsoft.Maui.Controls.resources => 0x9bb8448481fdd63a => 15
	i64 11226290749488709958, ; 179: Microsoft.Extensions.Options.dll => 0x9bcbcbf50c874146 => 57
	i64 11340910727871153756, ; 180: Xamarin.AndroidX.CursorAdapter => 0x9d630238642d465c => 78
	i64 11485890710487134646, ; 181: System.Runtime.InteropServices => 0x9f6614bf0f8b71b6 => 128
	i64 11518296021396496455, ; 182: id\Microsoft.Maui.Controls.resources => 0x9fd9353475222047 => 13
	i64 11529969570048099689, ; 183: Xamarin.AndroidX.ViewPager.dll => 0xa002ae3c4dc7c569 => 95
	i64 11530571088791430846, ; 184: Microsoft.Extensions.Logging => 0xa004d1504ccd66be => 55
	i64 11597940890313164233, ; 185: netstandard => 0xa0f429ca8d1805c9 => 141
	i64 11705530742807338875, ; 186: he/Microsoft.Maui.Controls.resources.dll => 0xa272663128721f7b => 9
	i64 11739066727115742305, ; 187: SQLite-net.dll => 0xa2e98afdf8575c61 => 66
	i64 11806260347154423189, ; 188: SQLite-net => 0xa3d8433bc5eb5d95 => 66
	i64 12048689113179125827, ; 189: Microsoft.Extensions.FileProviders.Physical => 0xa7358ae968287843 => 50
	i64 12058074296353848905, ; 190: Microsoft.Extensions.FileSystemGlobbing.dll => 0xa756e2afa5707e49 => 51
	i64 12145679461940342714, ; 191: System.Text.Json => 0xa88e1f1ebcb62fba => 134
	i64 12269460666702402136, ; 192: System.Collections.Immutable.dll => 0xaa45e178506c9258 => 102
	i64 12279246230491828964, ; 193: SQLitePCLRaw.provider.e_sqlite3.dll => 0xaa68a5636e0512e4 => 70
	i64 12310909314810916455, ; 194: Microsoft.Extensions.Localization.dll => 0xaad922cbbb5a2e67 => 53
	i64 12451044538927396471, ; 195: Xamarin.AndroidX.Fragment.dll => 0xaccaff0a2955b677 => 81
	i64 12466513435562512481, ; 196: Xamarin.AndroidX.Loader.dll => 0xad01f3eb52569061 => 86
	i64 12475113361194491050, ; 197: _Microsoft.Android.Resource.Designer.dll => 0xad2081818aba1caa => 34
	i64 12538491095302438457, ; 198: Xamarin.AndroidX.CardView.dll => 0xae01ab382ae67e39 => 74
	i64 12550732019250633519, ; 199: System.IO.Compression => 0xae2d28465e8e1b2f => 113
	i64 12681088699309157496, ; 200: it/Microsoft.Maui.Controls.resources.dll => 0xaffc46fc178aec78 => 14
	i64 12700543734426720211, ; 201: Xamarin.AndroidX.Collection => 0xb041653c70d157d3 => 75
	i64 12823819093633476069, ; 202: th/Microsoft.Maui.Controls.resources.dll => 0xb1f75b85abe525e5 => 27
	i64 12843321153144804894, ; 203: Microsoft.Extensions.Primitives => 0xb23ca48abd74d61e => 58
	i64 13003699287675270979, ; 204: Microsoft.AspNetCore.Components.WebView.Maui => 0xb4766b9b07e27743 => 40
	i64 13221551921002590604, ; 205: ca/Microsoft.Maui.Controls.resources.dll => 0xb77c636bdebe318c => 1
	i64 13222659110913276082, ; 206: ja/Microsoft.Maui.Controls.resources.dll => 0xb78052679c1178b2 => 15
	i64 13343850469010654401, ; 207: Mono.Android.Runtime.dll => 0xb92ee14d854f44c1 => 144
	i64 13381594904270902445, ; 208: he\Microsoft.Maui.Controls.resources => 0xb9b4f9aaad3e94ad => 9
	i64 13465488254036897740, ; 209: Xamarin.Kotlin.StdLib => 0xbadf06394d106fcc => 98
	i64 13467053111158216594, ; 210: uk/Microsoft.Maui.Controls.resources.dll => 0xbae49573fde79792 => 29
	i64 13540124433173649601, ; 211: vi\Microsoft.Maui.Controls.resources => 0xbbe82f6eede718c1 => 30
	i64 13545416393490209236, ; 212: id/Microsoft.Maui.Controls.resources.dll => 0xbbfafc7174bc99d4 => 13
	i64 13550417756503177631, ; 213: Microsoft.Extensions.FileProviders.Abstractions.dll => 0xbc0cc1280684799f => 47
	i64 13572454107664307259, ; 214: Xamarin.AndroidX.RecyclerView.dll => 0xbc5b0b19d99f543b => 91
	i64 13717397318615465333, ; 215: System.ComponentModel.Primitives.dll => 0xbe5dfc2ef2f87d75 => 106
	i64 13755568601956062840, ; 216: fr/Microsoft.Maui.Controls.resources.dll => 0xbee598c36b1b9678 => 8
	i64 13814445057219246765, ; 217: hr/Microsoft.Maui.Controls.resources.dll => 0xbfb6c49664b43aad => 11
	i64 13881769479078963060, ; 218: System.Console.dll => 0xc0a5f3cade5c6774 => 109
	i64 13959074834287824816, ; 219: Xamarin.AndroidX.Fragment => 0xc1b8989a7ad20fb0 => 81
	i64 14100563506285742564, ; 220: da/Microsoft.Maui.Controls.resources.dll => 0xc3af43cd0cff89e4 => 3
	i64 14124974489674258913, ; 221: Xamarin.AndroidX.CardView => 0xc405fd76067d19e1 => 74
	i64 14125464355221830302, ; 222: System.Threading.dll => 0xc407bafdbc707a9e => 137
	i64 14461014870687870182, ; 223: System.Net.Requests.dll => 0xc8afd8683afdece6 => 121
	i64 14464374589798375073, ; 224: ru\Microsoft.Maui.Controls.resources => 0xc8bbc80dcb1e5ea1 => 24
	i64 14522721392235705434, ; 225: el/Microsoft.Maui.Controls.resources.dll => 0xc98b12295c2cf45a => 5
	i64 14551742072151931844, ; 226: System.Text.Encodings.Web.dll => 0xc9f22c50f1b8fbc4 => 133
	i64 14669215534098758659, ; 227: Microsoft.Extensions.DependencyInjection.dll => 0xcb9385ceb3993c03 => 43
	i64 14705122255218365489, ; 228: ko\Microsoft.Maui.Controls.resources => 0xcc1316c7b0fb5431 => 16
	i64 14744092281598614090, ; 229: zh-Hans\Microsoft.Maui.Controls.resources => 0xcc9d89d004439a4a => 32
	i64 14852515768018889994, ; 230: Xamarin.AndroidX.CursorAdapter.dll => 0xce1ebc6625a76d0a => 78
	i64 14892012299694389861, ; 231: zh-Hant/Microsoft.Maui.Controls.resources.dll => 0xceab0e490a083a65 => 33
	i64 14904040806490515477, ; 232: ar\Microsoft.Maui.Controls.resources => 0xced5ca2604cb2815 => 0
	i64 14954917835170835695, ; 233: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 0xcf8a8a895a82ecef => 44
	i64 14987728460634540364, ; 234: System.IO.Compression.dll => 0xcfff1ba06622494c => 113
	i64 15024878362326791334, ; 235: System.Net.Http.Json => 0xd0831743ebf0f4a6 => 118
	i64 15051741671811457419, ; 236: Microsoft.Extensions.Diagnostics.Abstractions.dll => 0xd0e2874d8f44218b => 46
	i64 15076659072870671916, ; 237: System.ObjectModel.dll => 0xd13b0d8c1620662c => 123
	i64 15111608613780139878, ; 238: ms\Microsoft.Maui.Controls.resources => 0xd1b737f831192f66 => 17
	i64 15115185479366240210, ; 239: System.IO.Compression.Brotli.dll => 0xd1c3ed1c1bc467d2 => 112
	i64 15133485256822086103, ; 240: System.Linq.dll => 0xd204f0a9127dd9d7 => 116
	i64 15227001540531775957, ; 241: Microsoft.Extensions.Configuration.Abstractions.dll => 0xd3512d3999b8e9d5 => 42
	i64 15370028218478381000, ; 242: Microsoft.Extensions.Localization.Abstractions => 0xd54d4f3b162247c8 => 54
	i64 15370334346939861994, ; 243: Xamarin.AndroidX.Core.dll => 0xd54e65a72c560bea => 77
	i64 15391712275433856905, ; 244: Microsoft.Extensions.DependencyInjection.Abstractions => 0xd59a58c406411f89 => 44
	i64 15427448221306938193, ; 245: Microsoft.AspNetCore.Components.Web => 0xd6194e6b4dbb6351 => 38
	i64 15481710163200268842, ; 246: Microsoft.Extensions.FileProviders.Composite => 0xd6da155e291b5a2a => 48
	i64 15527772828719725935, ; 247: System.Console => 0xd77dbb1e38cd3d6f => 109
	i64 15536481058354060254, ; 248: de\Microsoft.Maui.Controls.resources => 0xd79cab34eec75bde => 4
	i64 15582737692548360875, ; 249: Xamarin.AndroidX.Lifecycle.ViewModelSavedState => 0xd841015ed86f6aab => 85
	i64 15609085926864131306, ; 250: System.dll => 0xd89e9cf3334914ea => 140
	i64 15661133872274321916, ; 251: System.Xml.ReaderWriter.dll => 0xd9578647d4bfb1fc => 139
	i64 15664356999916475676, ; 252: de/Microsoft.Maui.Controls.resources.dll => 0xd962f9b2b6ecd51c => 4
	i64 15735700225633954557, ; 253: Microsoft.Extensions.Localization => 0xda606ffbe0f22afd => 53
	i64 15743187114543869802, ; 254: hu/Microsoft.Maui.Controls.resources.dll => 0xda7b09450ae4ef6a => 12
	i64 15783653065526199428, ; 255: el\Microsoft.Maui.Controls.resources => 0xdb0accd674b1c484 => 5
	i64 16154507427712707110, ; 256: System => 0xe03056ea4e39aa26 => 140
	i64 16288847719894691167, ; 257: nb\Microsoft.Maui.Controls.resources => 0xe20d9cb300c12d5f => 18
	i64 16321164108206115771, ; 258: Microsoft.Extensions.Logging.Abstractions.dll => 0xe2806c487e7b0bbb => 56
	i64 16558262036769511634, ; 259: Microsoft.Extensions.Http => 0xe5cac397cf7b98d2 => 52
	i64 16649148416072044166, ; 260: Microsoft.Maui.Graphics => 0xe70da84600bb4e86 => 64
	i64 16677317093839702854, ; 261: Xamarin.AndroidX.Navigation.UI => 0xe771bb8960dd8b46 => 90
	i64 16755018182064898362, ; 262: SQLitePCLRaw.core.dll => 0xe885c843c330813a => 68
	i64 16890310621557459193, ; 263: System.Text.RegularExpressions.dll => 0xea66700587f088f9 => 135
	i64 16942731696432749159, ; 264: sk\Microsoft.Maui.Controls.resources => 0xeb20acb622a01a67 => 25
	i64 16998075588627545693, ; 265: Xamarin.AndroidX.Navigation.Fragment => 0xebe54bb02d623e5d => 88
	i64 17008137082415910100, ; 266: System.Collections.NonGeneric => 0xec090a90408c8cd4 => 103
	i64 17031351772568316411, ; 267: Xamarin.AndroidX.Navigation.Common.dll => 0xec5b843380a769fb => 87
	i64 17062143951396181894, ; 268: System.ComponentModel.Primitives => 0xecc8e986518c9786 => 106
	i64 17079998892748052666, ; 269: Microsoft.AspNetCore.Components.dll => 0xed08587fce5018ba => 36
	i64 17089008752050867324, ; 270: zh-Hans/Microsoft.Maui.Controls.resources.dll => 0xed285aeb25888c7c => 32
	i64 17187273293601214786, ; 271: System.ComponentModel.Annotations.dll => 0xee8575ff9aa89142 => 105
	i64 17205988430934219272, ; 272: Microsoft.Extensions.FileSystemGlobbing => 0xeec7f35113509a08 => 51
	i64 17230721278011714856, ; 273: System.Private.Xml.Linq => 0xef1fd1b5c7a72d28 => 125
	i64 17342750010158924305, ; 274: hi\Microsoft.Maui.Controls.resources => 0xf0add33f97ecc211 => 10
	i64 17438153253682247751, ; 275: sk/Microsoft.Maui.Controls.resources.dll => 0xf200c3fe308d7847 => 25
	i64 17514990004910432069, ; 276: fr\Microsoft.Maui.Controls.resources => 0xf311be9c6f341f45 => 8
	i64 17623389608345532001, ; 277: pl\Microsoft.Maui.Controls.resources => 0xf492db79dfbef661 => 20
	i64 17702523067201099846, ; 278: zh-HK/Microsoft.Maui.Controls.resources.dll => 0xf5abfef008ae1846 => 31
	i64 17704177640604968747, ; 279: Xamarin.AndroidX.Loader => 0xf5b1dfc36cac272b => 86
	i64 17710060891934109755, ; 280: Xamarin.AndroidX.Lifecycle.ViewModel => 0xf5c6c68c9e45303b => 84
	i64 17712670374920797664, ; 281: System.Runtime.InteropServices.dll => 0xf5d00bdc38bd3de0 => 128
	i64 17777860260071588075, ; 282: System.Runtime.Numerics.dll => 0xf6b7a5b72419c0eb => 130
	i64 18025913125965088385, ; 283: System.Threading => 0xfa28e87b91334681 => 137
	i64 18096026207707417514, ; 284: MudBlazor => 0xfb21fff5848f4baa => 65
	i64 18099568558057551825, ; 285: nl/Microsoft.Maui.Controls.resources.dll => 0xfb2e95b53ad977d1 => 19
	i64 18121036031235206392, ; 286: Xamarin.AndroidX.Navigation.Common => 0xfb7ada42d3d42cf8 => 87
	i64 18245806341561545090, ; 287: System.Collections.Concurrent.dll => 0xfd3620327d587182 => 101
	i64 18305135509493619199, ; 288: Xamarin.AndroidX.Navigation.Runtime.dll => 0xfe08e7c2d8c199ff => 89
	i64 18324163916253801303, ; 289: it\Microsoft.Maui.Controls.resources => 0xfe4c81ff0a56ab57 => 14
	i64 18370042311372477656, ; 290: SQLitePCLRaw.lib.e_sqlite3.android.dll => 0xfeef80274e4094d8 => 69
	i64 18380184030268848184 ; 291: Xamarin.AndroidX.VersionedParcelable => 0xff1387fe3e7b7838 => 94
], align 8

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [292 x i32] [
	i32 58, ; 0
	i32 145, ; 1
	i32 63, ; 2
	i32 115, ; 3
	i32 75, ; 4
	i32 92, ; 5
	i32 7, ; 6
	i32 49, ; 7
	i32 136, ; 8
	i32 108, ; 9
	i32 10, ; 10
	i32 69, ; 11
	i32 80, ; 12
	i32 97, ; 13
	i32 18, ; 14
	i32 68, ; 15
	i32 88, ; 16
	i32 114, ; 17
	i32 120, ; 18
	i32 60, ; 19
	i32 144, ; 20
	i32 70, ; 21
	i32 136, ; 22
	i32 16, ; 23
	i32 73, ; 24
	i32 85, ; 25
	i32 117, ; 26
	i32 124, ; 27
	i32 59, ; 28
	i32 72, ; 29
	i32 127, ; 30
	i32 6, ; 31
	i32 92, ; 32
	i32 111, ; 33
	i32 28, ; 34
	i32 61, ; 35
	i32 28, ; 36
	i32 84, ; 37
	i32 2, ; 38
	i32 20, ; 39
	i32 111, ; 40
	i32 80, ; 41
	i32 101, ; 42
	i32 40, ; 43
	i32 24, ; 44
	i32 83, ; 45
	i32 133, ; 46
	i32 76, ; 47
	i32 131, ; 48
	i32 71, ; 49
	i32 27, ; 50
	i32 43, ; 51
	i32 2, ; 52
	i32 59, ; 53
	i32 100, ; 54
	i32 7, ; 55
	i32 97, ; 56
	i32 82, ; 57
	i32 122, ; 58
	i32 130, ; 59
	i32 99, ; 60
	i32 47, ; 61
	i32 63, ; 62
	i32 41, ; 63
	i32 93, ; 64
	i32 142, ; 65
	i32 22, ; 66
	i32 131, ; 67
	i32 42, ; 68
	i32 139, ; 69
	i32 41, ; 70
	i32 141, ; 71
	i32 91, ; 72
	i32 39, ; 73
	i32 55, ; 74
	i32 50, ; 75
	i32 61, ; 76
	i32 121, ; 77
	i32 117, ; 78
	i32 126, ; 79
	i32 33, ; 80
	i32 108, ; 81
	i32 115, ; 82
	i32 107, ; 83
	i32 67, ; 84
	i32 30, ; 85
	i32 37, ; 86
	i32 94, ; 87
	i32 52, ; 88
	i32 114, ; 89
	i32 0, ; 90
	i32 105, ; 91
	i32 71, ; 92
	i32 93, ; 93
	i32 129, ; 94
	i32 35, ; 95
	i32 38, ; 96
	i32 129, ; 97
	i32 35, ; 98
	i32 127, ; 99
	i32 26, ; 100
	i32 29, ; 101
	i32 112, ; 102
	i32 132, ; 103
	i32 96, ; 104
	i32 54, ; 105
	i32 45, ; 106
	i32 23, ; 107
	i32 67, ; 108
	i32 23, ; 109
	i32 134, ; 110
	i32 34, ; 111
	i32 83, ; 112
	i32 11, ; 113
	i32 79, ; 114
	i32 57, ; 115
	i32 19, ; 116
	i32 22, ; 117
	i32 138, ; 118
	i32 122, ; 119
	i32 39, ; 120
	i32 125, ; 121
	i32 26, ; 122
	i32 116, ; 123
	i32 107, ; 124
	i32 138, ; 125
	i32 123, ; 126
	i32 119, ; 127
	i32 17, ; 128
	i32 142, ; 129
	i32 98, ; 130
	i32 73, ; 131
	i32 46, ; 132
	i32 65, ; 133
	i32 37, ; 134
	i32 104, ; 135
	i32 82, ; 136
	i32 118, ; 137
	i32 110, ; 138
	i32 143, ; 139
	i32 104, ; 140
	i32 64, ; 141
	i32 100, ; 142
	i32 132, ; 143
	i32 90, ; 144
	i32 102, ; 145
	i32 124, ; 146
	i32 21, ; 147
	i32 143, ; 148
	i32 89, ; 149
	i32 21, ; 150
	i32 110, ; 151
	i32 45, ; 152
	i32 31, ; 153
	i32 96, ; 154
	i32 72, ; 155
	i32 135, ; 156
	i32 76, ; 157
	i32 103, ; 158
	i32 145, ; 159
	i32 62, ; 160
	i32 6, ; 161
	i32 119, ; 162
	i32 126, ; 163
	i32 60, ; 164
	i32 3, ; 165
	i32 79, ; 166
	i32 99, ; 167
	i32 77, ; 168
	i32 1, ; 169
	i32 49, ; 170
	i32 120, ; 171
	i32 56, ; 172
	i32 62, ; 173
	i32 48, ; 174
	i32 12, ; 175
	i32 95, ; 176
	i32 36, ; 177
	i32 15, ; 178
	i32 57, ; 179
	i32 78, ; 180
	i32 128, ; 181
	i32 13, ; 182
	i32 95, ; 183
	i32 55, ; 184
	i32 141, ; 185
	i32 9, ; 186
	i32 66, ; 187
	i32 66, ; 188
	i32 50, ; 189
	i32 51, ; 190
	i32 134, ; 191
	i32 102, ; 192
	i32 70, ; 193
	i32 53, ; 194
	i32 81, ; 195
	i32 86, ; 196
	i32 34, ; 197
	i32 74, ; 198
	i32 113, ; 199
	i32 14, ; 200
	i32 75, ; 201
	i32 27, ; 202
	i32 58, ; 203
	i32 40, ; 204
	i32 1, ; 205
	i32 15, ; 206
	i32 144, ; 207
	i32 9, ; 208
	i32 98, ; 209
	i32 29, ; 210
	i32 30, ; 211
	i32 13, ; 212
	i32 47, ; 213
	i32 91, ; 214
	i32 106, ; 215
	i32 8, ; 216
	i32 11, ; 217
	i32 109, ; 218
	i32 81, ; 219
	i32 3, ; 220
	i32 74, ; 221
	i32 137, ; 222
	i32 121, ; 223
	i32 24, ; 224
	i32 5, ; 225
	i32 133, ; 226
	i32 43, ; 227
	i32 16, ; 228
	i32 32, ; 229
	i32 78, ; 230
	i32 33, ; 231
	i32 0, ; 232
	i32 44, ; 233
	i32 113, ; 234
	i32 118, ; 235
	i32 46, ; 236
	i32 123, ; 237
	i32 17, ; 238
	i32 112, ; 239
	i32 116, ; 240
	i32 42, ; 241
	i32 54, ; 242
	i32 77, ; 243
	i32 44, ; 244
	i32 38, ; 245
	i32 48, ; 246
	i32 109, ; 247
	i32 4, ; 248
	i32 85, ; 249
	i32 140, ; 250
	i32 139, ; 251
	i32 4, ; 252
	i32 53, ; 253
	i32 12, ; 254
	i32 5, ; 255
	i32 140, ; 256
	i32 18, ; 257
	i32 56, ; 258
	i32 52, ; 259
	i32 64, ; 260
	i32 90, ; 261
	i32 68, ; 262
	i32 135, ; 263
	i32 25, ; 264
	i32 88, ; 265
	i32 103, ; 266
	i32 87, ; 267
	i32 106, ; 268
	i32 36, ; 269
	i32 32, ; 270
	i32 105, ; 271
	i32 51, ; 272
	i32 125, ; 273
	i32 10, ; 274
	i32 25, ; 275
	i32 8, ; 276
	i32 20, ; 277
	i32 31, ; 278
	i32 86, ; 279
	i32 84, ; 280
	i32 128, ; 281
	i32 130, ; 282
	i32 137, ; 283
	i32 65, ; 284
	i32 19, ; 285
	i32 87, ; 286
	i32 101, ; 287
	i32 89, ; 288
	i32 14, ; 289
	i32 69, ; 290
	i32 94 ; 291
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 8

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 8

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 0, ; id 0x0; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 8

; Functions

; Function attributes: "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.str.0)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 8, !tbaa !3
	ret void
}

; Strings
@.str.0 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" }

; Metadata
!llvm.module.flags = !{!0, !1, !7, !8, !9, !10}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!"Xamarin.Android remotes/origin/release/8.0.4xx @ 82d8938cf80f6d5fa6c28529ddfbdb753d805ab4"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"branch-target-enforcement", i32 0}
!8 = !{i32 1, !"sign-return-address", i32 0}
!9 = !{i32 1, !"sign-return-address-all", i32 0}
!10 = !{i32 1, !"sign-return-address-with-bkey", i32 0}
