; ModuleID = 'marshal_methods.armeabi-v7a.ll'
source_filename = "marshal_methods.armeabi-v7a.ll"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [146 x ptr] zeroinitializer, align 4

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [292 x i32] [
	i32 42639949, ; 0: System.Threading.Thread => 0x28aa24d => 136
	i32 67008169, ; 1: zh-Hant\Microsoft.Maui.Controls.resources => 0x3fe76a9 => 33
	i32 72070932, ; 2: Microsoft.Maui.Graphics.dll => 0x44bb714 => 64
	i32 98325684, ; 3: Microsoft.Extensions.Diagnostics.Abstractions => 0x5dc54b4 => 46
	i32 117431740, ; 4: System.Runtime.InteropServices => 0x6ffddbc => 128
	i32 159306688, ; 5: System.ComponentModel.Annotations => 0x97ed3c0 => 105
	i32 165246403, ; 6: Xamarin.AndroidX.Collection.dll => 0x9d975c3 => 75
	i32 182336117, ; 7: Xamarin.AndroidX.SwipeRefreshLayout.dll => 0xade3a75 => 93
	i32 195452805, ; 8: vi/Microsoft.Maui.Controls.resources.dll => 0xba65f85 => 30
	i32 199333315, ; 9: zh-HK/Microsoft.Maui.Controls.resources.dll => 0xbe195c3 => 31
	i32 205061960, ; 10: System.ComponentModel => 0xc38ff48 => 108
	i32 221958352, ; 11: Microsoft.Extensions.Diagnostics.dll => 0xd3ad0d0 => 45
	i32 254259026, ; 12: Microsoft.AspNetCore.Components.dll => 0xf27af52 => 36
	i32 280992041, ; 13: cs/Microsoft.Maui.Controls.resources.dll => 0x10bf9929 => 2
	i32 291275502, ; 14: Microsoft.Extensions.Http.dll => 0x115c82ee => 52
	i32 317674968, ; 15: vi\Microsoft.Maui.Controls.resources => 0x12ef55d8 => 30
	i32 318968648, ; 16: Xamarin.AndroidX.Activity.dll => 0x13031348 => 71
	i32 336156722, ; 17: ja/Microsoft.Maui.Controls.resources.dll => 0x14095832 => 15
	i32 342366114, ; 18: Xamarin.AndroidX.Lifecycle.Common => 0x146817a2 => 82
	i32 347068432, ; 19: SQLitePCLRaw.lib.e_sqlite3.android.dll => 0x14afd810 => 69
	i32 356389973, ; 20: it/Microsoft.Maui.Controls.resources.dll => 0x153e1455 => 14
	i32 379916513, ; 21: System.Threading.Thread.dll => 0x16a510e1 => 136
	i32 385762202, ; 22: System.Memory.dll => 0x16fe439a => 117
	i32 395744057, ; 23: _Microsoft.Android.Resource.Designer => 0x17969339 => 34
	i32 435591531, ; 24: sv/Microsoft.Maui.Controls.resources.dll => 0x19f6996b => 26
	i32 442565967, ; 25: System.Collections => 0x1a61054f => 104
	i32 450948140, ; 26: Xamarin.AndroidX.Fragment.dll => 0x1ae0ec2c => 81
	i32 469710990, ; 27: System.dll => 0x1bff388e => 140
	i32 498788369, ; 28: System.ObjectModel => 0x1dbae811 => 123
	i32 500358224, ; 29: id/Microsoft.Maui.Controls.resources.dll => 0x1dd2dc50 => 13
	i32 503918385, ; 30: fi/Microsoft.Maui.Controls.resources.dll => 0x1e092f31 => 7
	i32 513247710, ; 31: Microsoft.Extensions.Primitives.dll => 0x1e9789de => 58
	i32 539058512, ; 32: Microsoft.Extensions.Logging => 0x20216150 => 55
	i32 571435654, ; 33: Microsoft.Extensions.FileProviders.Embedded.dll => 0x220f6a86 => 49
	i32 592146354, ; 34: pt-BR/Microsoft.Maui.Controls.resources.dll => 0x234b6fb2 => 21
	i32 627609679, ; 35: Xamarin.AndroidX.CustomView => 0x2568904f => 79
	i32 627931235, ; 36: nl\Microsoft.Maui.Controls.resources => 0x256d7863 => 19
	i32 662205335, ; 37: System.Text.Encodings.Web.dll => 0x27787397 => 133
	i32 663517072, ; 38: Xamarin.AndroidX.VersionedParcelable => 0x278c7790 => 94
	i32 672442732, ; 39: System.Collections.Concurrent => 0x2814a96c => 101
	i32 688181140, ; 40: ca/Microsoft.Maui.Controls.resources.dll => 0x2904cf94 => 1
	i32 690569205, ; 41: System.Xml.Linq.dll => 0x29293ff5 => 138
	i32 706645707, ; 42: ko/Microsoft.Maui.Controls.resources.dll => 0x2a1e8ecb => 16
	i32 709557578, ; 43: de/Microsoft.Maui.Controls.resources.dll => 0x2a4afd4a => 4
	i32 722857257, ; 44: System.Runtime.Loader.dll => 0x2b15ed29 => 129
	i32 748832960, ; 45: SQLitePCLRaw.batteries_v2 => 0x2ca248c0 => 67
	i32 759454413, ; 46: System.Net.Requests => 0x2d445acd => 121
	i32 775507847, ; 47: System.IO.Compression => 0x2e394f87 => 113
	i32 777317022, ; 48: sk\Microsoft.Maui.Controls.resources => 0x2e54ea9e => 25
	i32 789151979, ; 49: Microsoft.Extensions.Options => 0x2f0980eb => 57
	i32 804008546, ; 50: Microsoft.AspNetCore.Components.WebView.Maui => 0x2fec3262 => 40
	i32 823281589, ; 51: System.Private.Uri.dll => 0x311247b5 => 124
	i32 830298997, ; 52: System.IO.Compression.Brotli => 0x317d5b75 => 112
	i32 878954865, ; 53: System.Net.Http.Json => 0x3463c971 => 118
	i32 904024072, ; 54: System.ComponentModel.Primitives.dll => 0x35e25008 => 106
	i32 926902833, ; 55: tr/Microsoft.Maui.Controls.resources.dll => 0x373f6a31 => 28
	i32 949847801, ; 56: HealthandLife-App.dll => 0x389d86f9 => 100
	i32 967690846, ; 57: Xamarin.AndroidX.Lifecycle.Common.dll => 0x39adca5e => 82
	i32 992768348, ; 58: System.Collections.dll => 0x3b2c715c => 104
	i32 999186168, ; 59: Microsoft.Extensions.FileSystemGlobbing.dll => 0x3b8e5ef8 => 51
	i32 1012816738, ; 60: Xamarin.AndroidX.SavedState.dll => 0x3c5e5b62 => 92
	i32 1028951442, ; 61: Microsoft.Extensions.DependencyInjection.Abstractions => 0x3d548d92 => 44
	i32 1029334545, ; 62: da/Microsoft.Maui.Controls.resources.dll => 0x3d5a6611 => 3
	i32 1035644815, ; 63: Xamarin.AndroidX.AppCompat => 0x3dbaaf8f => 72
	i32 1036536393, ; 64: System.Drawing.Primitives.dll => 0x3dc84a49 => 111
	i32 1044663988, ; 65: System.Linq.Expressions.dll => 0x3e444eb4 => 115
	i32 1048992957, ; 66: Microsoft.Extensions.Diagnostics.Abstractions.dll => 0x3e865cbd => 46
	i32 1052210849, ; 67: Xamarin.AndroidX.Lifecycle.ViewModel.dll => 0x3eb776a1 => 84
	i32 1082857460, ; 68: System.ComponentModel.TypeConverter => 0x408b17f4 => 107
	i32 1084122840, ; 69: Xamarin.Kotlin.StdLib => 0x409e66d8 => 98
	i32 1098259244, ; 70: System => 0x41761b2c => 140
	i32 1118262833, ; 71: ko\Microsoft.Maui.Controls.resources => 0x42a75631 => 16
	i32 1168523401, ; 72: pt\Microsoft.Maui.Controls.resources => 0x45a64089 => 22
	i32 1173126369, ; 73: Microsoft.Extensions.FileProviders.Abstractions.dll => 0x45ec7ce1 => 47
	i32 1178241025, ; 74: Xamarin.AndroidX.Navigation.Runtime.dll => 0x463a8801 => 89
	i32 1203215381, ; 75: pl/Microsoft.Maui.Controls.resources.dll => 0x47b79c15 => 20
	i32 1234928153, ; 76: nb/Microsoft.Maui.Controls.resources.dll => 0x499b8219 => 18
	i32 1260983243, ; 77: cs\Microsoft.Maui.Controls.resources => 0x4b2913cb => 2
	i32 1292207520, ; 78: SQLitePCLRaw.core.dll => 0x4d0585a0 => 68
	i32 1293217323, ; 79: Xamarin.AndroidX.DrawerLayout.dll => 0x4d14ee2b => 80
	i32 1324164729, ; 80: System.Linq => 0x4eed2679 => 116
	i32 1373134921, ; 81: zh-Hans\Microsoft.Maui.Controls.resources => 0x51d86049 => 32
	i32 1376866003, ; 82: Xamarin.AndroidX.SavedState => 0x52114ed3 => 92
	i32 1406073936, ; 83: Xamarin.AndroidX.CoordinatorLayout => 0x53cefc50 => 76
	i32 1430672901, ; 84: ar\Microsoft.Maui.Controls.resources => 0x55465605 => 0
	i32 1454105418, ; 85: Microsoft.Extensions.FileProviders.Composite => 0x56abe34a => 48
	i32 1461004990, ; 86: es\Microsoft.Maui.Controls.resources => 0x57152abe => 6
	i32 1461234159, ; 87: System.Collections.Immutable.dll => 0x5718a9ef => 102
	i32 1462112819, ; 88: System.IO.Compression.dll => 0x57261233 => 113
	i32 1469204771, ; 89: Xamarin.AndroidX.AppCompat.AppCompatResources => 0x57924923 => 73
	i32 1470490898, ; 90: Microsoft.Extensions.Primitives => 0x57a5e912 => 58
	i32 1479771757, ; 91: System.Collections.Immutable => 0x5833866d => 102
	i32 1480492111, ; 92: System.IO.Compression.Brotli.dll => 0x583e844f => 112
	i32 1493001747, ; 93: hi/Microsoft.Maui.Controls.resources.dll => 0x58fd6613 => 10
	i32 1505131794, ; 94: Microsoft.Extensions.Http => 0x59b67d12 => 52
	i32 1514721132, ; 95: el/Microsoft.Maui.Controls.resources.dll => 0x5a48cf6c => 5
	i32 1521091094, ; 96: Microsoft.Extensions.FileSystemGlobbing => 0x5aaa0216 => 51
	i32 1543031311, ; 97: System.Text.RegularExpressions.dll => 0x5bf8ca0f => 135
	i32 1546581739, ; 98: Microsoft.AspNetCore.Components.WebView.Maui.dll => 0x5c2ef6eb => 40
	i32 1551623176, ; 99: sk/Microsoft.Maui.Controls.resources.dll => 0x5c7be408 => 25
	i32 1622152042, ; 100: Xamarin.AndroidX.Loader.dll => 0x60b0136a => 86
	i32 1624863272, ; 101: Xamarin.AndroidX.ViewPager2 => 0x60d97228 => 96
	i32 1636350590, ; 102: Xamarin.AndroidX.CursorAdapter => 0x6188ba7e => 78
	i32 1639515021, ; 103: System.Net.Http.dll => 0x61b9038d => 119
	i32 1639986890, ; 104: System.Text.RegularExpressions => 0x61c036ca => 135
	i32 1654881142, ; 105: Microsoft.AspNetCore.Components.WebView => 0x62a37b76 => 39
	i32 1657153582, ; 106: System.Runtime => 0x62c6282e => 131
	i32 1658251792, ; 107: Xamarin.Google.Android.Material.dll => 0x62d6ea10 => 97
	i32 1677501392, ; 108: System.Net.Primitives.dll => 0x63fca3d0 => 120
	i32 1679769178, ; 109: System.Security.Cryptography => 0x641f3e5a => 132
	i32 1711441057, ; 110: SQLitePCLRaw.lib.e_sqlite3.android => 0x660284a1 => 69
	i32 1729485958, ; 111: Xamarin.AndroidX.CardView.dll => 0x6715dc86 => 74
	i32 1736233607, ; 112: ro/Microsoft.Maui.Controls.resources.dll => 0x677cd287 => 23
	i32 1743415430, ; 113: ca\Microsoft.Maui.Controls.resources => 0x67ea6886 => 1
	i32 1760259689, ; 114: Microsoft.AspNetCore.Components.Web.dll => 0x68eb6e69 => 38
	i32 1766324549, ; 115: Xamarin.AndroidX.SwipeRefreshLayout => 0x6947f945 => 93
	i32 1770582343, ; 116: Microsoft.Extensions.Logging.dll => 0x6988f147 => 55
	i32 1780572499, ; 117: Mono.Android.Runtime.dll => 0x6a216153 => 144
	i32 1782862114, ; 118: ms\Microsoft.Maui.Controls.resources => 0x6a445122 => 17
	i32 1788241197, ; 119: Xamarin.AndroidX.Fragment => 0x6a96652d => 81
	i32 1793755602, ; 120: he\Microsoft.Maui.Controls.resources => 0x6aea89d2 => 9
	i32 1808609942, ; 121: Xamarin.AndroidX.Loader => 0x6bcd3296 => 86
	i32 1813058853, ; 122: Xamarin.Kotlin.StdLib.dll => 0x6c111525 => 98
	i32 1813201214, ; 123: Xamarin.Google.Android.Material => 0x6c13413e => 97
	i32 1818569960, ; 124: Xamarin.AndroidX.Navigation.UI.dll => 0x6c652ce8 => 90
	i32 1828688058, ; 125: Microsoft.Extensions.Logging.Abstractions.dll => 0x6cff90ba => 56
	i32 1842015223, ; 126: uk/Microsoft.Maui.Controls.resources.dll => 0x6dcaebf7 => 29
	i32 1853025655, ; 127: sv\Microsoft.Maui.Controls.resources => 0x6e72ed77 => 26
	i32 1858542181, ; 128: System.Linq.Expressions => 0x6ec71a65 => 115
	i32 1875935024, ; 129: fr\Microsoft.Maui.Controls.resources => 0x6fd07f30 => 8
	i32 1910275211, ; 130: System.Collections.NonGeneric.dll => 0x71dc7c8b => 103
	i32 1939592360, ; 131: System.Private.Xml.Linq => 0x739bd4a8 => 125
	i32 1968388702, ; 132: Microsoft.Extensions.Configuration.dll => 0x75533a5e => 41
	i32 1987243864, ; 133: FluentValidation => 0x7672ef58 => 35
	i32 2003115576, ; 134: el\Microsoft.Maui.Controls.resources => 0x77651e38 => 5
	i32 2019465201, ; 135: Xamarin.AndroidX.Lifecycle.ViewModel => 0x785e97f1 => 84
	i32 2025202353, ; 136: ar/Microsoft.Maui.Controls.resources.dll => 0x78b622b1 => 0
	i32 2045470958, ; 137: System.Private.Xml => 0x79eb68ee => 126
	i32 2055257422, ; 138: Xamarin.AndroidX.Lifecycle.LiveData.Core.dll => 0x7a80bd4e => 83
	i32 2066184531, ; 139: de\Microsoft.Maui.Controls.resources => 0x7b277953 => 4
	i32 2072397586, ; 140: Microsoft.Extensions.FileProviders.Physical => 0x7b864712 => 50
	i32 2079903147, ; 141: System.Runtime.dll => 0x7bf8cdab => 131
	i32 2090596640, ; 142: System.Numerics.Vectors => 0x7c9bf920 => 122
	i32 2103459038, ; 143: SQLitePCLRaw.provider.e_sqlite3.dll => 0x7d603cde => 70
	i32 2127167465, ; 144: System.Console => 0x7ec9ffe9 => 109
	i32 2159891885, ; 145: Microsoft.Maui => 0x80bd55ad => 62
	i32 2169148018, ; 146: hu\Microsoft.Maui.Controls.resources => 0x814a9272 => 12
	i32 2181898931, ; 147: Microsoft.Extensions.Options.dll => 0x820d22b3 => 57
	i32 2192057212, ; 148: Microsoft.Extensions.Logging.Abstractions => 0x82a8237c => 56
	i32 2193016926, ; 149: System.ObjectModel.dll => 0x82b6c85e => 123
	i32 2201107256, ; 150: Xamarin.KotlinX.Coroutines.Core.Jvm.dll => 0x83323b38 => 99
	i32 2201231467, ; 151: System.Net.Http => 0x8334206b => 119
	i32 2207618523, ; 152: it\Microsoft.Maui.Controls.resources => 0x839595db => 14
	i32 2266799131, ; 153: Microsoft.Extensions.Configuration.Abstractions => 0x871c9c1b => 42
	i32 2270573516, ; 154: fr/Microsoft.Maui.Controls.resources.dll => 0x875633cc => 8
	i32 2279755925, ; 155: Xamarin.AndroidX.RecyclerView.dll => 0x87e25095 => 91
	i32 2303942373, ; 156: nb\Microsoft.Maui.Controls.resources => 0x89535ee5 => 18
	i32 2305521784, ; 157: System.Private.CoreLib.dll => 0x896b7878 => 142
	i32 2340441535, ; 158: System.Runtime.InteropServices.RuntimeInformation.dll => 0x8b804dbf => 127
	i32 2353062107, ; 159: System.Net.Primitives => 0x8c40e0db => 120
	i32 2368005991, ; 160: System.Xml.ReaderWriter.dll => 0x8d24e767 => 139
	i32 2371007202, ; 161: Microsoft.Extensions.Configuration => 0x8d52b2e2 => 41
	i32 2395872292, ; 162: id\Microsoft.Maui.Controls.resources => 0x8ece1c24 => 13
	i32 2411328690, ; 163: Microsoft.AspNetCore.Components => 0x8fb9f4b2 => 36
	i32 2427813419, ; 164: hi\Microsoft.Maui.Controls.resources => 0x90b57e2b => 10
	i32 2435356389, ; 165: System.Console.dll => 0x912896e5 => 109
	i32 2442556106, ; 166: Microsoft.JSInterop.dll => 0x919672ca => 59
	i32 2465273461, ; 167: SQLitePCLRaw.batteries_v2.dll => 0x92f11675 => 67
	i32 2471841756, ; 168: netstandard.dll => 0x93554fdc => 141
	i32 2475788418, ; 169: Java.Interop.dll => 0x93918882 => 143
	i32 2480646305, ; 170: Microsoft.Maui.Controls => 0x93dba8a1 => 60
	i32 2550873716, ; 171: hr\Microsoft.Maui.Controls.resources => 0x980b3e74 => 11
	i32 2570120770, ; 172: System.Text.Encodings.Web => 0x9930ee42 => 133
	i32 2585813321, ; 173: Microsoft.AspNetCore.Components.Forms => 0x9a206149 => 37
	i32 2592341985, ; 174: Microsoft.Extensions.FileProviders.Abstractions => 0x9a83ffe1 => 47
	i32 2593496499, ; 175: pl\Microsoft.Maui.Controls.resources => 0x9a959db3 => 20
	i32 2605712449, ; 176: Xamarin.KotlinX.Coroutines.Core.Jvm => 0x9b500441 => 99
	i32 2617129537, ; 177: System.Private.Xml.dll => 0x9bfe3a41 => 126
	i32 2620871830, ; 178: Xamarin.AndroidX.CursorAdapter.dll => 0x9c375496 => 78
	i32 2626831493, ; 179: ja\Microsoft.Maui.Controls.resources => 0x9c924485 => 15
	i32 2663698177, ; 180: System.Runtime.Loader => 0x9ec4cf01 => 129
	i32 2665622720, ; 181: System.Drawing.Primitives => 0x9ee22cc0 => 111
	i32 2692077919, ; 182: Microsoft.AspNetCore.Components.WebView.dll => 0xa075d95f => 39
	i32 2724373263, ; 183: System.Runtime.Numerics.dll => 0xa262a30f => 130
	i32 2732626843, ; 184: Xamarin.AndroidX.Activity => 0xa2e0939b => 71
	i32 2737747696, ; 185: Xamarin.AndroidX.AppCompat.AppCompatResources.dll => 0xa32eb6f0 => 73
	i32 2752995522, ; 186: pt-BR\Microsoft.Maui.Controls.resources => 0xa41760c2 => 21
	i32 2758225723, ; 187: Microsoft.Maui.Controls.Xaml => 0xa4672f3b => 61
	i32 2764765095, ; 188: Microsoft.Maui.dll => 0xa4caf7a7 => 62
	i32 2778768386, ; 189: Xamarin.AndroidX.ViewPager.dll => 0xa5a0a402 => 95
	i32 2785988530, ; 190: th\Microsoft.Maui.Controls.resources => 0xa60ecfb2 => 27
	i32 2801831435, ; 191: Microsoft.Maui.Graphics => 0xa7008e0b => 64
	i32 2806116107, ; 192: es/Microsoft.Maui.Controls.resources.dll => 0xa741ef0b => 6
	i32 2810250172, ; 193: Xamarin.AndroidX.CoordinatorLayout.dll => 0xa78103bc => 76
	i32 2820942282, ; 194: MudBlazor.dll => 0xa82429ca => 65
	i32 2831556043, ; 195: nl/Microsoft.Maui.Controls.resources.dll => 0xa8c61dcb => 19
	i32 2853208004, ; 196: Xamarin.AndroidX.ViewPager => 0xaa107fc4 => 95
	i32 2861189240, ; 197: Microsoft.Maui.Essentials => 0xaa8a4878 => 63
	i32 2892341533, ; 198: Microsoft.AspNetCore.Components.Web => 0xac65a11d => 38
	i32 2909740682, ; 199: System.Private.CoreLib => 0xad6f1e8a => 142
	i32 2911054922, ; 200: Microsoft.Extensions.FileProviders.Physical.dll => 0xad832c4a => 50
	i32 2916838712, ; 201: Xamarin.AndroidX.ViewPager2.dll => 0xaddb6d38 => 96
	i32 2919462931, ; 202: System.Numerics.Vectors.dll => 0xae037813 => 122
	i32 2959614098, ; 203: System.ComponentModel.dll => 0xb0682092 => 108
	i32 2978675010, ; 204: Xamarin.AndroidX.DrawerLayout => 0xb18af942 => 80
	i32 3020703001, ; 205: Microsoft.Extensions.Diagnostics => 0xb40c4519 => 45
	i32 3038032645, ; 206: _Microsoft.Android.Resource.Designer.dll => 0xb514b305 => 34
	i32 3057625584, ; 207: Xamarin.AndroidX.Navigation.Common => 0xb63fa9f0 => 87
	i32 3059408633, ; 208: Mono.Android.Runtime => 0xb65adef9 => 144
	i32 3059793426, ; 209: System.ComponentModel.Primitives => 0xb660be12 => 106
	i32 3060069052, ; 210: MudBlazor => 0xb664f2bc => 65
	i32 3077302341, ; 211: hu/Microsoft.Maui.Controls.resources.dll => 0xb76be845 => 12
	i32 3178803400, ; 212: Xamarin.AndroidX.Navigation.Fragment.dll => 0xbd78b0c8 => 88
	i32 3191323132, ; 213: HealthandLife-App => 0xbe37b9fc => 100
	i32 3220365878, ; 214: System.Threading => 0xbff2e236 => 137
	i32 3258312781, ; 215: Xamarin.AndroidX.CardView => 0xc235e84d => 74
	i32 3280506390, ; 216: System.ComponentModel.Annotations.dll => 0xc3888e16 => 105
	i32 3286872994, ; 217: SQLite-net.dll => 0xc3e9b3a2 => 66
	i32 3305363605, ; 218: fi\Microsoft.Maui.Controls.resources => 0xc503d895 => 7
	i32 3316684772, ; 219: System.Net.Requests.dll => 0xc5b097e4 => 121
	i32 3317135071, ; 220: Xamarin.AndroidX.CustomView.dll => 0xc5b776df => 79
	i32 3346324047, ; 221: Xamarin.AndroidX.Navigation.Runtime => 0xc774da4f => 89
	i32 3357674450, ; 222: ru\Microsoft.Maui.Controls.resources => 0xc8220bd2 => 24
	i32 3358260929, ; 223: System.Text.Json => 0xc82afec1 => 134
	i32 3360279109, ; 224: SQLitePCLRaw.core => 0xc849ca45 => 68
	i32 3362522851, ; 225: Xamarin.AndroidX.Core => 0xc86c06e3 => 77
	i32 3366347497, ; 226: Java.Interop => 0xc8a662e9 => 143
	i32 3374999561, ; 227: Xamarin.AndroidX.RecyclerView => 0xc92a6809 => 91
	i32 3381016424, ; 228: da\Microsoft.Maui.Controls.resources => 0xc9863768 => 3
	i32 3406629867, ; 229: Microsoft.Extensions.FileProviders.Composite.dll => 0xcb0d0beb => 48
	i32 3428513518, ; 230: Microsoft.Extensions.DependencyInjection.dll => 0xcc5af6ee => 43
	i32 3430777524, ; 231: netstandard => 0xcc7d82b4 => 141
	i32 3463511458, ; 232: hr/Microsoft.Maui.Controls.resources.dll => 0xce70fda2 => 11
	i32 3464190856, ; 233: Microsoft.AspNetCore.Components.Forms.dll => 0xce7b5b88 => 37
	i32 3471940407, ; 234: System.ComponentModel.TypeConverter.dll => 0xcef19b37 => 107
	i32 3476120550, ; 235: Mono.Android => 0xcf3163e6 => 145
	i32 3479583265, ; 236: ru/Microsoft.Maui.Controls.resources.dll => 0xcf663a21 => 24
	i32 3484440000, ; 237: ro\Microsoft.Maui.Controls.resources => 0xcfb055c0 => 23
	i32 3485117614, ; 238: System.Text.Json.dll => 0xcfbaacae => 134
	i32 3500000672, ; 239: Microsoft.JSInterop => 0xd09dc5a0 => 59
	i32 3509114376, ; 240: System.Xml.Linq => 0xd128d608 => 138
	i32 3580758918, ; 241: zh-HK\Microsoft.Maui.Controls.resources => 0xd56e0b86 => 31
	i32 3592435036, ; 242: Microsoft.Extensions.Localization.Abstractions => 0xd620355c => 54
	i32 3608519521, ; 243: System.Linq.dll => 0xd715a361 => 116
	i32 3623953038, ; 244: FluentValidation.dll => 0xd801228e => 35
	i32 3624195450, ; 245: System.Runtime.InteropServices.RuntimeInformation => 0xd804d57a => 127
	i32 3641597786, ; 246: Xamarin.AndroidX.Lifecycle.LiveData.Core => 0xd90e5f5a => 83
	i32 3643446276, ; 247: tr\Microsoft.Maui.Controls.resources => 0xd92a9404 => 28
	i32 3643854240, ; 248: Xamarin.AndroidX.Navigation.Fragment => 0xd930cda0 => 88
	i32 3657292374, ; 249: Microsoft.Extensions.Configuration.Abstractions.dll => 0xd9fdda56 => 42
	i32 3672681054, ; 250: Mono.Android.dll => 0xdae8aa5e => 145
	i32 3697841164, ; 251: zh-Hant/Microsoft.Maui.Controls.resources.dll => 0xdc68940c => 33
	i32 3724971120, ; 252: Xamarin.AndroidX.Navigation.Common.dll => 0xde068c70 => 87
	i32 3737834244, ; 253: System.Net.Http.Json.dll => 0xdecad304 => 118
	i32 3748608112, ; 254: System.Diagnostics.DiagnosticSource => 0xdf6f3870 => 110
	i32 3754567612, ; 255: SQLitePCLRaw.provider.e_sqlite3 => 0xdfca27bc => 70
	i32 3776403777, ; 256: Microsoft.Extensions.Localization.Abstractions.dll => 0xe1175941 => 54
	i32 3786282454, ; 257: Xamarin.AndroidX.Collection => 0xe1ae15d6 => 75
	i32 3792276235, ; 258: System.Collections.NonGeneric => 0xe2098b0b => 103
	i32 3823082795, ; 259: System.Security.Cryptography.dll => 0xe3df9d2b => 132
	i32 3841636137, ; 260: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 0xe4fab729 => 44
	i32 3849253459, ; 261: System.Runtime.InteropServices.dll => 0xe56ef253 => 128
	i32 3876362041, ; 262: SQLite-net => 0xe70c9739 => 66
	i32 3889960447, ; 263: zh-Hans/Microsoft.Maui.Controls.resources.dll => 0xe7dc15ff => 32
	i32 3896106733, ; 264: System.Collections.Concurrent.dll => 0xe839deed => 101
	i32 3896760992, ; 265: Xamarin.AndroidX.Core.dll => 0xe843daa0 => 77
	i32 3898971068, ; 266: Microsoft.Extensions.Localization.dll => 0xe86593bc => 53
	i32 3921031405, ; 267: Xamarin.AndroidX.VersionedParcelable.dll => 0xe9b630ed => 94
	i32 3928044579, ; 268: System.Xml.ReaderWriter => 0xea213423 => 139
	i32 3931092270, ; 269: Xamarin.AndroidX.Navigation.UI => 0xea4fb52e => 90
	i32 3954195687, ; 270: Microsoft.Extensions.Localization => 0xebb03ce7 => 53
	i32 3955647286, ; 271: Xamarin.AndroidX.AppCompat.dll => 0xebc66336 => 72
	i32 3980434154, ; 272: th/Microsoft.Maui.Controls.resources.dll => 0xed409aea => 27
	i32 3987592930, ; 273: he/Microsoft.Maui.Controls.resources.dll => 0xedadd6e2 => 9
	i32 4025784931, ; 274: System.Memory => 0xeff49a63 => 117
	i32 4046471985, ; 275: Microsoft.Maui.Controls.Xaml.dll => 0xf1304331 => 61
	i32 4068434129, ; 276: System.Private.Xml.Linq.dll => 0xf27f60d1 => 125
	i32 4073602200, ; 277: System.Threading.dll => 0xf2ce3c98 => 137
	i32 4094352644, ; 278: Microsoft.Maui.Essentials.dll => 0xf40add04 => 63
	i32 4100113165, ; 279: System.Private.Uri => 0xf462c30d => 124
	i32 4102112229, ; 280: pt/Microsoft.Maui.Controls.resources.dll => 0xf48143e5 => 22
	i32 4125707920, ; 281: ms/Microsoft.Maui.Controls.resources.dll => 0xf5e94e90 => 17
	i32 4126470640, ; 282: Microsoft.Extensions.DependencyInjection => 0xf5f4f1f0 => 43
	i32 4127667938, ; 283: System.IO.FileSystem.Watcher => 0xf60736e2 => 114
	i32 4150914736, ; 284: uk\Microsoft.Maui.Controls.resources => 0xf769eeb0 => 29
	i32 4164802419, ; 285: System.IO.FileSystem.Watcher.dll => 0xf83dd773 => 114
	i32 4182413190, ; 286: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll => 0xf94a8f86 => 85
	i32 4213026141, ; 287: System.Diagnostics.DiagnosticSource.dll => 0xfb1dad5d => 110
	i32 4271975918, ; 288: Microsoft.Maui.Controls.dll => 0xfea12dee => 60
	i32 4274976490, ; 289: System.Runtime.Numerics => 0xfecef6ea => 130
	i32 4292120959, ; 290: Xamarin.AndroidX.Lifecycle.ViewModelSavedState => 0xffd4917f => 85
	i32 4294648842 ; 291: Microsoft.Extensions.FileProviders.Embedded => 0xfffb240a => 49
], align 4

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [292 x i32] [
	i32 136, ; 0
	i32 33, ; 1
	i32 64, ; 2
	i32 46, ; 3
	i32 128, ; 4
	i32 105, ; 5
	i32 75, ; 6
	i32 93, ; 7
	i32 30, ; 8
	i32 31, ; 9
	i32 108, ; 10
	i32 45, ; 11
	i32 36, ; 12
	i32 2, ; 13
	i32 52, ; 14
	i32 30, ; 15
	i32 71, ; 16
	i32 15, ; 17
	i32 82, ; 18
	i32 69, ; 19
	i32 14, ; 20
	i32 136, ; 21
	i32 117, ; 22
	i32 34, ; 23
	i32 26, ; 24
	i32 104, ; 25
	i32 81, ; 26
	i32 140, ; 27
	i32 123, ; 28
	i32 13, ; 29
	i32 7, ; 30
	i32 58, ; 31
	i32 55, ; 32
	i32 49, ; 33
	i32 21, ; 34
	i32 79, ; 35
	i32 19, ; 36
	i32 133, ; 37
	i32 94, ; 38
	i32 101, ; 39
	i32 1, ; 40
	i32 138, ; 41
	i32 16, ; 42
	i32 4, ; 43
	i32 129, ; 44
	i32 67, ; 45
	i32 121, ; 46
	i32 113, ; 47
	i32 25, ; 48
	i32 57, ; 49
	i32 40, ; 50
	i32 124, ; 51
	i32 112, ; 52
	i32 118, ; 53
	i32 106, ; 54
	i32 28, ; 55
	i32 100, ; 56
	i32 82, ; 57
	i32 104, ; 58
	i32 51, ; 59
	i32 92, ; 60
	i32 44, ; 61
	i32 3, ; 62
	i32 72, ; 63
	i32 111, ; 64
	i32 115, ; 65
	i32 46, ; 66
	i32 84, ; 67
	i32 107, ; 68
	i32 98, ; 69
	i32 140, ; 70
	i32 16, ; 71
	i32 22, ; 72
	i32 47, ; 73
	i32 89, ; 74
	i32 20, ; 75
	i32 18, ; 76
	i32 2, ; 77
	i32 68, ; 78
	i32 80, ; 79
	i32 116, ; 80
	i32 32, ; 81
	i32 92, ; 82
	i32 76, ; 83
	i32 0, ; 84
	i32 48, ; 85
	i32 6, ; 86
	i32 102, ; 87
	i32 113, ; 88
	i32 73, ; 89
	i32 58, ; 90
	i32 102, ; 91
	i32 112, ; 92
	i32 10, ; 93
	i32 52, ; 94
	i32 5, ; 95
	i32 51, ; 96
	i32 135, ; 97
	i32 40, ; 98
	i32 25, ; 99
	i32 86, ; 100
	i32 96, ; 101
	i32 78, ; 102
	i32 119, ; 103
	i32 135, ; 104
	i32 39, ; 105
	i32 131, ; 106
	i32 97, ; 107
	i32 120, ; 108
	i32 132, ; 109
	i32 69, ; 110
	i32 74, ; 111
	i32 23, ; 112
	i32 1, ; 113
	i32 38, ; 114
	i32 93, ; 115
	i32 55, ; 116
	i32 144, ; 117
	i32 17, ; 118
	i32 81, ; 119
	i32 9, ; 120
	i32 86, ; 121
	i32 98, ; 122
	i32 97, ; 123
	i32 90, ; 124
	i32 56, ; 125
	i32 29, ; 126
	i32 26, ; 127
	i32 115, ; 128
	i32 8, ; 129
	i32 103, ; 130
	i32 125, ; 131
	i32 41, ; 132
	i32 35, ; 133
	i32 5, ; 134
	i32 84, ; 135
	i32 0, ; 136
	i32 126, ; 137
	i32 83, ; 138
	i32 4, ; 139
	i32 50, ; 140
	i32 131, ; 141
	i32 122, ; 142
	i32 70, ; 143
	i32 109, ; 144
	i32 62, ; 145
	i32 12, ; 146
	i32 57, ; 147
	i32 56, ; 148
	i32 123, ; 149
	i32 99, ; 150
	i32 119, ; 151
	i32 14, ; 152
	i32 42, ; 153
	i32 8, ; 154
	i32 91, ; 155
	i32 18, ; 156
	i32 142, ; 157
	i32 127, ; 158
	i32 120, ; 159
	i32 139, ; 160
	i32 41, ; 161
	i32 13, ; 162
	i32 36, ; 163
	i32 10, ; 164
	i32 109, ; 165
	i32 59, ; 166
	i32 67, ; 167
	i32 141, ; 168
	i32 143, ; 169
	i32 60, ; 170
	i32 11, ; 171
	i32 133, ; 172
	i32 37, ; 173
	i32 47, ; 174
	i32 20, ; 175
	i32 99, ; 176
	i32 126, ; 177
	i32 78, ; 178
	i32 15, ; 179
	i32 129, ; 180
	i32 111, ; 181
	i32 39, ; 182
	i32 130, ; 183
	i32 71, ; 184
	i32 73, ; 185
	i32 21, ; 186
	i32 61, ; 187
	i32 62, ; 188
	i32 95, ; 189
	i32 27, ; 190
	i32 64, ; 191
	i32 6, ; 192
	i32 76, ; 193
	i32 65, ; 194
	i32 19, ; 195
	i32 95, ; 196
	i32 63, ; 197
	i32 38, ; 198
	i32 142, ; 199
	i32 50, ; 200
	i32 96, ; 201
	i32 122, ; 202
	i32 108, ; 203
	i32 80, ; 204
	i32 45, ; 205
	i32 34, ; 206
	i32 87, ; 207
	i32 144, ; 208
	i32 106, ; 209
	i32 65, ; 210
	i32 12, ; 211
	i32 88, ; 212
	i32 100, ; 213
	i32 137, ; 214
	i32 74, ; 215
	i32 105, ; 216
	i32 66, ; 217
	i32 7, ; 218
	i32 121, ; 219
	i32 79, ; 220
	i32 89, ; 221
	i32 24, ; 222
	i32 134, ; 223
	i32 68, ; 224
	i32 77, ; 225
	i32 143, ; 226
	i32 91, ; 227
	i32 3, ; 228
	i32 48, ; 229
	i32 43, ; 230
	i32 141, ; 231
	i32 11, ; 232
	i32 37, ; 233
	i32 107, ; 234
	i32 145, ; 235
	i32 24, ; 236
	i32 23, ; 237
	i32 134, ; 238
	i32 59, ; 239
	i32 138, ; 240
	i32 31, ; 241
	i32 54, ; 242
	i32 116, ; 243
	i32 35, ; 244
	i32 127, ; 245
	i32 83, ; 246
	i32 28, ; 247
	i32 88, ; 248
	i32 42, ; 249
	i32 145, ; 250
	i32 33, ; 251
	i32 87, ; 252
	i32 118, ; 253
	i32 110, ; 254
	i32 70, ; 255
	i32 54, ; 256
	i32 75, ; 257
	i32 103, ; 258
	i32 132, ; 259
	i32 44, ; 260
	i32 128, ; 261
	i32 66, ; 262
	i32 32, ; 263
	i32 101, ; 264
	i32 77, ; 265
	i32 53, ; 266
	i32 94, ; 267
	i32 139, ; 268
	i32 90, ; 269
	i32 53, ; 270
	i32 72, ; 271
	i32 27, ; 272
	i32 9, ; 273
	i32 117, ; 274
	i32 61, ; 275
	i32 125, ; 276
	i32 137, ; 277
	i32 63, ; 278
	i32 124, ; 279
	i32 22, ; 280
	i32 17, ; 281
	i32 43, ; 282
	i32 114, ; 283
	i32 29, ; 284
	i32 114, ; 285
	i32 85, ; 286
	i32 110, ; 287
	i32 60, ; 288
	i32 130, ; 289
	i32 85, ; 290
	i32 49 ; 291
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 4

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 4

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 0, ; id 0x0; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 4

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
	store ptr %fn, ptr @get_function_pointer, align 4, !tbaa !3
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
attributes #0 = { "min-legal-vector-width"="0" mustprogress nofree norecurse nosync "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { noreturn "no-trapping-math"="true" nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

; Metadata
!llvm.module.flags = !{!0, !1, !7}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!"Xamarin.Android remotes/origin/release/8.0.4xx @ 82d8938cf80f6d5fa6c28529ddfbdb753d805ab4"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"min_enum_size", i32 4}
