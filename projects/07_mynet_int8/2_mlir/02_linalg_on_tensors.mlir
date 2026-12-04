#map = affine_map<(d0, d1, d2, d3) -> (0, 0, d2, d3)>
#map1 = affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>
#map2 = affine_map<(d0, d1) -> (d0)>
#map3 = affine_map<(d0, d1) -> (d0, d1)>
#map4 = affine_map<(d0, d1) -> (d1)>
#map5 = affine_map<(d0, d1, d2, d3) -> (0, d1, 0, d3)>
#map6 = affine_map<(d0, d1, d2, d3) -> (d0, d1, d2)>
#map7 = affine_map<(d0, d1, d2) -> (d0, d1, d2)>
#map8 = affine_map<(d0, d1, d2) -> (d0, d2)>
#map9 = affine_map<(d0, d1) -> (0, d1)>
#map10 = affine_map<(d0, d1) -> (0, 0)>
#map11 = affine_map<(d0, d1) -> ()>
#map12 = affine_map<(d0, d1, d2) -> (0, d1, 0)>
#map13 = affine_map<(d0, d1, d2) -> (0, d1, d2)>
module attributes {torch.debug_module_name = "MyNetNarrow"} {
  ml_program.global private mutable @global_seed(dense<0> : tensor<i64>) : tensor<i64>
  func.func @forward(%arg0: tensor<1x1x32x32xi8>) -> tensor<1x2xi32> {
    %cst = arith.constant dense<[[352, 376]]> : tensor<1x2xi32>
    %c0_i32 = arith.constant 0 : i32
    %c0_i16 = arith.constant 0 : i16
    %cst_0 = arith.constant dense<[[94, -91], [96, -103], [69, -92], [-4, 62]]> : tensor<4x2xi8>
    %cst_1 = arith.constant dense<[[80, -8, -240, -112]]> : tensor<1x4xi32>
    %cst_2 = arith.constant dense<[[-37, -34, -35, 7], [51, -69, 56, -9], [-8, 69, -54, 44], [-13, -103, -2, 65], [-24, -8, -4, 8], [56, -6, -11, -11], [-93, 30, 1, 50], [-47, 1, 75, 72]]> : tensor<8x4xi8>
    %cst_3 = arith.constant dense<[[40, 0, 24, 32, -8, 0, -40, -8]]> : tensor<1x8xi32>
    %cst_4 = arith.constant dense<"0x06FFFE04FC01FA06F70D0101FA00F3FBF908FC0002FF00FFFC0D01FF0307F702FB04FE03F60EFA020509FC03FD05F5FEF90401080406F7F9FB0606010000FFFFF901FA0B0408F404F70900FFFB0BF708FA09FD05F9FE01FA0506080C0401F7050204F80D010CF8F90201F8000508F9F9FF0C0806FA06FFFCFA05F5FEF80DEFF900080304FC03FE06F7030003F600FFFCF902FF0700FEFC08FA07FFFE030BFD0803010703FF06F60003070109FD020109FB04FB0501000301FEFDFC1AF8FBFF070502002305F8FB1008FF0D28F5F00A1404FB082AF6F9121101F7131FFBF4101204FA021A04F70B12FA05FE08FE010107000807040009F909F80503FFF806F8FAF908080700060506FA0B0502FC08FCFE0202FE070101F5050205FE010309FBFEF90805FA010CFDFE000A03EEFD14F6FA0210EBF0FD06F103FD1DD2F3F80AE903FE1BD7FFFB18E5F7FF19F0140313D9EE030C0318FD0FF2F405FB100F05020E12F8F40C14FBE9141FFCFD0A0CFB02051202090004FE0DF6FD0503FB06F610FAFA05FE0308FD03FE0406FF0408FD0DFD04000A0B0CFDFFFA08F8001508FCFC010900F017FE0406F904FAF3110003F91306F6FDF8FFF8EE2619050BEE0901E7152C0511E511F7E60321F80DF819F7FFFA080101FD10000AF0FCFBFE0F05FE0DF7F7FB070CFBFA0CEDF5FBFE12E1F60100ED02F407F9FAFB0805FA0B00FD000D00F80109FC0DF60003FF020909FEF60A00FB04F20C15FEF1030D03EF1E13F8F70103F9ED2DFCF6050100FCEF2C03FC00020306E52BF4FCFD06FF02EE1FE7F6F5EBFEFAF9FBCEF8F3F902FE0100CDFF04F50A090A09E9F622FCF20511FDECFC18FEE6FB0A00E7F81DF1DFFD10FBDBF813EBDDF7F60EE9000907FAFEFC0401F70BF6FFF8FE0807F704F806F80B03050202F506FEF71110FFF3020D01F02FF60506FFFBFBE33FD7FB0406EE04D82DDEFA0FFDF0FBDF2DDAFD0FC0E608D22ED6FEFADFDF02E504BC03ED02FCF80AEAC3F9F2F405FC10EBDFFD1CF4EBFF1AEADC0124E9E0001EE7E1F932E8D7FF1FDBCFF921E9D40211FBF6010BFD03FF0B030CF6FFF8FEFA0B0403FFFD0106020A0108F708FD08F7FF0EFE0103F2FFF9F411E4F70EF8EFFB0409CC021EFAE7FA0111E3F607D2FAFDEE12E9F7F9CBFCFBF314F801EC01FDFFF308E707EC0D0D040CF3E2F7F8FF1BFC07FFE6FA19F7F5FF0D0CEF0520F4EB0509FDF2FD20F7E2FD12EDE60112F2EDFF13E407F614F2FDFE02FD06FBFEFA0200FF0501F9FF00FC040AFFFE0408F9F8060B0AF4010CFFF70411F0F3F811FCF20617E20AFF0FF700FD0CF608FEF9E30DF80403FFFBFA01FAFAFD0CF3F90B1EE605FEFCE1FE122CE5FF0C0AE40711EDF7FA0A06E6F80FFEEBF7FF00F1F807F4F1F90012F7FB02FAEAF703FC01FFFD04FFFD0BF513000CF103030E05F7FE08F9FE03000000FB000305F7040709F902FC08040FFA0CFC050208F920E925FB050303FB1DD82F040D0C05FB09F8FCF6121705FD17E1FBFA1023F1FD0DF0F4F81710DAF618EBEFFF1912E1F90815EC0403F406FD000E010507FFFFFDF50809F6FF02FEFBF70E10FDF5120401F8092202F10819F8FB102601F2F91AFE06F4F00408EBF50503000DFD0A01FEFBFE01FFF80AF80A0702FE1D03FF080F031CEC36FBFE0E14F610F039020D200A0214ED0AFC080CFBFD15F613020E01EDFA06FA290509D0EB04020402050CF4F1F9000B0CF608FE1102031222FBFF0506FDF60B13FBF70F0605FC0716F9F1131400F2001F06EDF51102E51A1CFDEAFE190106F3F0F809EEFCFC03030CFA09FB02FD08040CF9060001FAF8FB2501F81517041AEF1FF7FC1016030EE914F7090F0B030400FBF608F1FDF804F7FD010EDD01FDFCFB210207C904F70A080FF907FDFEFB0E060BFFF80E0DFDFC160105F3140C00040613FFF81010FAF7FF20FCFB090DFFF6101AFEF3EE0FFFF60716FDFFF20D0411F2FD0116EFF4F8FE090AF80404FFF9FF020A01FC040BFCF6022A02F7132005FC020BF9FA1E1EFB0FF5E404010B1304FFF6E106F6DA0E00000302FBF6E026FFF705F9FCF21618FFED0FEA02EF341A00DE23EEF8F41A0B03F30FF701020A0EFEF2110500EF0C0AFFF9141103F1030CFFF21613F6F4F315F8070809F702F7FAFA09F8F80105F10205080001000BFDFEF8FA0A08F601FE0900F1081BF9F416190AF21702F6E81A1C05E413E4F9EF0C1D01F515DCFBF6FD00F7E912B50502FFE101EB12AFFC0424EFF9DC2AD0030325D8FFF318E805041AF5FDF0160501F52A0BFCF11712F6F11216FFF31E1002F3021106ED1A1600EB0512FF0603060401FC02060605F9F602F4FD030306070202F90AFA05FF0004FCFB0003FC0D0CF6F7070DFCE81CFDFEF90D10FEE923E905F30C0704E826EDF8F8150300EC22EE000713F004FE0EFC010D1FF1FF0EFB1E01FB2D04FE0E002B05F6321902FFFF280400281CF7000C1A04F60B1805F1131AFCE6041BF8FC091404F5FF0DFF0B020EF6030201FD0303FFF906F4FDFA07FA03FC0BFB09FF090808FB04F60A05FE0A09050AF707FCFD0EED010AF5F6F9F41BDB0313E5E7FAFE1DEB030FF1DEF5F0120CF8FA0CFD03FF021DFD010C07FC0CFE22FF01160DF9FC051EFFF61917FA0DFA17010F0A0803040421FAF6090E03030A1DFBFD050E05FE020E0404020A01080905FB04FE09FC06FAFDF80FF905FC0709070304F8FD01FFF90803FFFF050500FA00FB01F705010305FEFC0CFC01FA11FEF0F70AEFF7FA08FCF3F712EEF5F60BF5EA0017EDF60009F6F8FA12F8FCF90C00F40408F5F3F70700F6F70703FC05FF0309FC0100FCF9FF030AFEFD03FFFDFF010E01FEFF050105040A04FE0208FF0309FF030603FCF900030A0107FE07"> : tensor<256x8xi8>
    %cst_5 = arith.constant dense<127> : tensor<i32>
    %cst_6 = arith.constant dense<128> : tensor<i32>
    %cst_7 = arith.constant dense<400> : tensor<1x1xi32>
    %cst_8 = arith.constant dense<[[[[21, 22, -36, -56, -79], [17, 25, -6, -27, -48], [24, 31, -25, -53, -43], [24, 39, -5, -75, -39], [31, 33, -25, -18, -5]]]]> : tensor<1x1x5x5xi8>
    %cst_9 = arith.constant dense<[0, 1, 2, 3, 4, 2, 3, 4, 5, 6, 4, 5, 6, 7, 8, 6, 7, 8, 9, 10, 8, 9, 10, 11, 12, 10, 11, 12, 13, 14, 12, 13, 14, 15, 16, 14, 15, 16, 17, 18, 16, 17, 18, 19, 20, 18, 19, 20, 21, 22, 20, 21, 22, 23, 24, 22, 23, 24, 25, 26, 24, 25, 26, 27, 28, 26, 27, 28, 29, 30, 28, 29, 30, 31, 32, 30, 31, 32, 33, 34]> : tensor<80xi32>
    %0 = tensor.empty() : tensor<1x1x32x32xi16>
    %1 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%arg0 : tensor<1x1x32x32xi8>) outs(%0 : tensor<1x1x32x32xi16>) {
    ^bb0(%in: i8, %out: i16):
      %63 = arith.extsi %in : i8 to i16
      linalg.yield %63 : i16
    } -> tensor<1x1x32x32xi16>
    %padded = tensor.pad %1 low[0, 0, 2, 2] high[0, 0, 2, 2] {
    ^bb0(%arg1: index, %arg2: index, %arg3: index, %arg4: index):
      tensor.yield %c0_i16 : i16
    } : tensor<1x1x32x32xi16> to tensor<1x1x36x36xi16>
    %collapsed = tensor.collapse_shape %padded [[0, 1, 2], [3]] : tensor<1x1x36x36xi16> into tensor<36x36xi16>
    %2 = tensor.empty() : tensor<80x36xi16>
    %3 = linalg.generic {indexing_maps = [#map2, #map3], iterator_types = ["parallel", "parallel"]} ins(%cst_9 : tensor<80xi32>) outs(%2 : tensor<80x36xi16>) {
    ^bb0(%in: i32, %out: i16):
      %63 = arith.index_cast %in : i32 to index
      %64 = linalg.index 1 : index
      %extracted = tensor.extract %collapsed[%63, %64] : tensor<36x36xi16>
      linalg.yield %extracted : i16
    } -> tensor<80x36xi16>
    %4 = tensor.empty() : tensor<80x80xi16>
    %5 = linalg.generic {indexing_maps = [#map4, #map3], iterator_types = ["parallel", "parallel"]} ins(%cst_9 : tensor<80xi32>) outs(%4 : tensor<80x80xi16>) {
    ^bb0(%in: i32, %out: i16):
      %63 = arith.index_cast %in : i32 to index
      %64 = linalg.index 0 : index
      %extracted = tensor.extract %3[%64, %63] : tensor<80x36xi16>
      linalg.yield %extracted : i16
    } -> tensor<80x80xi16>
    %expanded = tensor.expand_shape %5 [[0, 1], [2, 3]] output_shape [16, 5, 16, 5] : tensor<80x80xi16> into tensor<16x5x16x5xi16>
    %6 = tensor.empty() : tensor<1x1x5x5xi16>
    %7 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%cst_8 : tensor<1x1x5x5xi8>) outs(%6 : tensor<1x1x5x5xi16>) {
    ^bb0(%in: i8, %out: i16):
      %63 = arith.extsi %in : i8 to i16
      linalg.yield %63 : i16
    } -> tensor<1x1x5x5xi16>
    %collapsed_10 = tensor.collapse_shape %7 [[0], [1, 2], [3]] : tensor<1x1x5x5xi16> into tensor<1x5x5xi16>
    %expanded_11 = tensor.expand_shape %collapsed_10 [[0], [1], [2, 3]] output_shape [1, 5, 1, 5] : tensor<1x5x5xi16> into tensor<1x5x1x5xi16>
    %8 = tensor.empty() : tensor<16x5x16x5xi16>
    %9 = linalg.generic {indexing_maps = [#map1, #map5, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%expanded, %expanded_11 : tensor<16x5x16x5xi16>, tensor<1x5x1x5xi16>) outs(%8 : tensor<16x5x16x5xi16>) {
    ^bb0(%in: i16, %in_20: i16, %out: i16):
      %63 = arith.muli %in, %in_20 : i16
      linalg.yield %63 : i16
    } -> tensor<16x5x16x5xi16>
    %10 = tensor.empty() : tensor<16x5x16xi32>
    %11 = linalg.fill ins(%c0_i32 : i32) outs(%10 : tensor<16x5x16xi32>) -> tensor<16x5x16xi32>
    %12 = linalg.generic {indexing_maps = [#map1, #map6], iterator_types = ["parallel", "parallel", "parallel", "reduction"]} ins(%9 : tensor<16x5x16x5xi16>) outs(%11 : tensor<16x5x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %63 = arith.extsi %in : i16 to i32
      %64 = arith.addi %63, %out : i32
      linalg.yield %64 : i32
    } -> tensor<16x5x16xi32>
    %13 = tensor.empty() : tensor<16x16xi32>
    %14 = linalg.fill ins(%c0_i32 : i32) outs(%13 : tensor<16x16xi32>) -> tensor<16x16xi32>
    %15 = linalg.generic {indexing_maps = [#map7, #map8], iterator_types = ["parallel", "reduction", "parallel"]} ins(%12 : tensor<16x5x16xi32>) outs(%14 : tensor<16x16xi32>) {
    ^bb0(%in: i32, %out: i32):
      %63 = arith.addi %in, %out : i32
      linalg.yield %63 : i32
    } -> tensor<16x16xi32>
    %collapsed_12 = tensor.collapse_shape %15 [[0, 1]] : tensor<16x16xi32> into tensor<256xi32>
    %expanded_13 = tensor.expand_shape %collapsed_12 [[0, 1]] output_shape [1, 256] : tensor<256xi32> into tensor<1x256xi32>
    %16 = tensor.empty() : tensor<1x256xi32>
    %17 = linalg.generic {indexing_maps = [#map9, #map10, #map3], iterator_types = ["parallel", "parallel"]} ins(%expanded_13, %cst_7 : tensor<1x256xi32>, tensor<1x1xi32>) outs(%16 : tensor<1x256xi32>) {
    ^bb0(%in: i32, %in_20: i32, %out: i32):
      %63 = arith.addi %in, %in_20 : i32
      linalg.yield %63 : i32
    } -> tensor<1x256xi32>
    %18 = linalg.generic {indexing_maps = [#map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%17 : tensor<1x256xi32>) outs(%16 : tensor<1x256xi32>) {
    ^bb0(%in: i32, %out: i32):
      %63 = arith.cmpi sgt, %in, %c0_i32 : i32
      %64 = arith.select %63, %in, %c0_i32 : i32
      linalg.yield %64 : i32
    } -> tensor<1x256xi32>
    %19 = linalg.generic {indexing_maps = [#map9, #map11, #map3], iterator_types = ["parallel", "parallel"]} ins(%18, %cst_6 : tensor<1x256xi32>, tensor<i32>) outs(%16 : tensor<1x256xi32>) {
    ^bb0(%in: i32, %in_20: i32, %out: i32):
      %63 = arith.divsi %in, %in_20 : i32
      linalg.yield %63 : i32
    } -> tensor<1x256xi32>
    %20 = linalg.generic {indexing_maps = [#map9, #map11, #map3], iterator_types = ["parallel", "parallel"]} ins(%19, %cst_5 : tensor<1x256xi32>, tensor<i32>) outs(%16 : tensor<1x256xi32>) {
    ^bb0(%in: i32, %in_20: i32, %out: i32):
      %63 = arith.cmpi slt, %in, %in_20 : i32
      %64 = arith.select %63, %in, %in_20 : i32
      linalg.yield %64 : i32
    } -> tensor<1x256xi32>
    %21 = tensor.empty() : tensor<1x256xi8>
    %22 = linalg.generic {indexing_maps = [#map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%20 : tensor<1x256xi32>) outs(%21 : tensor<1x256xi8>) {
    ^bb0(%in: i32, %out: i8):
      %63 = arith.trunci %in : i32 to i8
      linalg.yield %63 : i8
    } -> tensor<1x256xi8>
    %23 = tensor.empty() : tensor<256x8xi16>
    %24 = linalg.generic {indexing_maps = [#map3, #map3], iterator_types = ["parallel", "parallel"]} ins(%cst_4 : tensor<256x8xi8>) outs(%23 : tensor<256x8xi16>) {
    ^bb0(%in: i8, %out: i16):
      %63 = arith.extsi %in : i8 to i16
      linalg.yield %63 : i16
    } -> tensor<256x8xi16>
    %25 = tensor.empty() : tensor<1x256xi16>
    %26 = linalg.generic {indexing_maps = [#map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%22 : tensor<1x256xi8>) outs(%25 : tensor<1x256xi16>) {
    ^bb0(%in: i8, %out: i16):
      %63 = arith.extsi %in : i8 to i16
      linalg.yield %63 : i16
    } -> tensor<1x256xi16>
    %expanded_14 = tensor.expand_shape %26 [[0], [1, 2]] output_shape [1, 256, 1] : tensor<1x256xi16> into tensor<1x256x1xi16>
    %expanded_15 = tensor.expand_shape %24 [[0, 1], [2]] output_shape [1, 256, 8] : tensor<256x8xi16> into tensor<1x256x8xi16>
    %27 = tensor.empty() : tensor<1x256x8xi16>
    %28 = linalg.generic {indexing_maps = [#map12, #map13, #map7], iterator_types = ["parallel", "parallel", "parallel"]} ins(%expanded_14, %expanded_15 : tensor<1x256x1xi16>, tensor<1x256x8xi16>) outs(%27 : tensor<1x256x8xi16>) {
    ^bb0(%in: i16, %in_20: i16, %out: i16):
      %63 = arith.muli %in, %in_20 : i16
      linalg.yield %63 : i16
    } -> tensor<1x256x8xi16>
    %29 = tensor.empty() : tensor<1x8xi32>
    %30 = linalg.fill ins(%c0_i32 : i32) outs(%29 : tensor<1x8xi32>) -> tensor<1x8xi32>
    %31 = linalg.generic {indexing_maps = [#map7, #map8], iterator_types = ["parallel", "reduction", "parallel"]} ins(%28 : tensor<1x256x8xi16>) outs(%30 : tensor<1x8xi32>) {
    ^bb0(%in: i16, %out: i32):
      %63 = arith.extsi %in : i16 to i32
      %64 = arith.addi %63, %out : i32
      linalg.yield %64 : i32
    } -> tensor<1x8xi32>
    %32 = linalg.generic {indexing_maps = [#map9, #map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%31, %cst_3 : tensor<1x8xi32>, tensor<1x8xi32>) outs(%29 : tensor<1x8xi32>) {
    ^bb0(%in: i32, %in_20: i32, %out: i32):
      %63 = arith.addi %in, %in_20 : i32
      linalg.yield %63 : i32
    } -> tensor<1x8xi32>
    %33 = linalg.generic {indexing_maps = [#map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%32 : tensor<1x8xi32>) outs(%29 : tensor<1x8xi32>) {
    ^bb0(%in: i32, %out: i32):
      %63 = arith.cmpi sgt, %in, %c0_i32 : i32
      %64 = arith.select %63, %in, %c0_i32 : i32
      linalg.yield %64 : i32
    } -> tensor<1x8xi32>
    %34 = linalg.generic {indexing_maps = [#map9, #map11, #map3], iterator_types = ["parallel", "parallel"]} ins(%33, %cst_6 : tensor<1x8xi32>, tensor<i32>) outs(%29 : tensor<1x8xi32>) {
    ^bb0(%in: i32, %in_20: i32, %out: i32):
      %63 = arith.divsi %in, %in_20 : i32
      linalg.yield %63 : i32
    } -> tensor<1x8xi32>
    %35 = linalg.generic {indexing_maps = [#map9, #map11, #map3], iterator_types = ["parallel", "parallel"]} ins(%34, %cst_5 : tensor<1x8xi32>, tensor<i32>) outs(%29 : tensor<1x8xi32>) {
    ^bb0(%in: i32, %in_20: i32, %out: i32):
      %63 = arith.cmpi slt, %in, %in_20 : i32
      %64 = arith.select %63, %in, %in_20 : i32
      linalg.yield %64 : i32
    } -> tensor<1x8xi32>
    %36 = tensor.empty() : tensor<1x8xi8>
    %37 = linalg.generic {indexing_maps = [#map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%35 : tensor<1x8xi32>) outs(%36 : tensor<1x8xi8>) {
    ^bb0(%in: i32, %out: i8):
      %63 = arith.trunci %in : i32 to i8
      linalg.yield %63 : i8
    } -> tensor<1x8xi8>
    %38 = tensor.empty() : tensor<8x4xi16>
    %39 = linalg.generic {indexing_maps = [#map3, #map3], iterator_types = ["parallel", "parallel"]} ins(%cst_2 : tensor<8x4xi8>) outs(%38 : tensor<8x4xi16>) {
    ^bb0(%in: i8, %out: i16):
      %63 = arith.extsi %in : i8 to i16
      linalg.yield %63 : i16
    } -> tensor<8x4xi16>
    %40 = tensor.empty() : tensor<1x8xi16>
    %41 = linalg.generic {indexing_maps = [#map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%37 : tensor<1x8xi8>) outs(%40 : tensor<1x8xi16>) {
    ^bb0(%in: i8, %out: i16):
      %63 = arith.extsi %in : i8 to i16
      linalg.yield %63 : i16
    } -> tensor<1x8xi16>
    %expanded_16 = tensor.expand_shape %41 [[0], [1, 2]] output_shape [1, 8, 1] : tensor<1x8xi16> into tensor<1x8x1xi16>
    %expanded_17 = tensor.expand_shape %39 [[0, 1], [2]] output_shape [1, 8, 4] : tensor<8x4xi16> into tensor<1x8x4xi16>
    %42 = tensor.empty() : tensor<1x8x4xi16>
    %43 = linalg.generic {indexing_maps = [#map12, #map13, #map7], iterator_types = ["parallel", "parallel", "parallel"]} ins(%expanded_16, %expanded_17 : tensor<1x8x1xi16>, tensor<1x8x4xi16>) outs(%42 : tensor<1x8x4xi16>) {
    ^bb0(%in: i16, %in_20: i16, %out: i16):
      %63 = arith.muli %in, %in_20 : i16
      linalg.yield %63 : i16
    } -> tensor<1x8x4xi16>
    %44 = tensor.empty() : tensor<1x4xi32>
    %45 = linalg.fill ins(%c0_i32 : i32) outs(%44 : tensor<1x4xi32>) -> tensor<1x4xi32>
    %46 = linalg.generic {indexing_maps = [#map7, #map8], iterator_types = ["parallel", "reduction", "parallel"]} ins(%43 : tensor<1x8x4xi16>) outs(%45 : tensor<1x4xi32>) {
    ^bb0(%in: i16, %out: i32):
      %63 = arith.extsi %in : i16 to i32
      %64 = arith.addi %63, %out : i32
      linalg.yield %64 : i32
    } -> tensor<1x4xi32>
    %47 = linalg.generic {indexing_maps = [#map9, #map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%46, %cst_1 : tensor<1x4xi32>, tensor<1x4xi32>) outs(%44 : tensor<1x4xi32>) {
    ^bb0(%in: i32, %in_20: i32, %out: i32):
      %63 = arith.addi %in, %in_20 : i32
      linalg.yield %63 : i32
    } -> tensor<1x4xi32>
    %48 = linalg.generic {indexing_maps = [#map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%47 : tensor<1x4xi32>) outs(%44 : tensor<1x4xi32>) {
    ^bb0(%in: i32, %out: i32):
      %63 = arith.cmpi sgt, %in, %c0_i32 : i32
      %64 = arith.select %63, %in, %c0_i32 : i32
      linalg.yield %64 : i32
    } -> tensor<1x4xi32>
    %49 = linalg.generic {indexing_maps = [#map9, #map11, #map3], iterator_types = ["parallel", "parallel"]} ins(%48, %cst_6 : tensor<1x4xi32>, tensor<i32>) outs(%44 : tensor<1x4xi32>) {
    ^bb0(%in: i32, %in_20: i32, %out: i32):
      %63 = arith.divsi %in, %in_20 : i32
      linalg.yield %63 : i32
    } -> tensor<1x4xi32>
    %50 = linalg.generic {indexing_maps = [#map9, #map11, #map3], iterator_types = ["parallel", "parallel"]} ins(%49, %cst_5 : tensor<1x4xi32>, tensor<i32>) outs(%44 : tensor<1x4xi32>) {
    ^bb0(%in: i32, %in_20: i32, %out: i32):
      %63 = arith.cmpi slt, %in, %in_20 : i32
      %64 = arith.select %63, %in, %in_20 : i32
      linalg.yield %64 : i32
    } -> tensor<1x4xi32>
    %51 = tensor.empty() : tensor<1x4xi8>
    %52 = linalg.generic {indexing_maps = [#map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%50 : tensor<1x4xi32>) outs(%51 : tensor<1x4xi8>) {
    ^bb0(%in: i32, %out: i8):
      %63 = arith.trunci %in : i32 to i8
      linalg.yield %63 : i8
    } -> tensor<1x4xi8>
    %53 = tensor.empty() : tensor<4x2xi16>
    %54 = linalg.generic {indexing_maps = [#map3, #map3], iterator_types = ["parallel", "parallel"]} ins(%cst_0 : tensor<4x2xi8>) outs(%53 : tensor<4x2xi16>) {
    ^bb0(%in: i8, %out: i16):
      %63 = arith.extsi %in : i8 to i16
      linalg.yield %63 : i16
    } -> tensor<4x2xi16>
    %55 = tensor.empty() : tensor<1x4xi16>
    %56 = linalg.generic {indexing_maps = [#map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%52 : tensor<1x4xi8>) outs(%55 : tensor<1x4xi16>) {
    ^bb0(%in: i8, %out: i16):
      %63 = arith.extsi %in : i8 to i16
      linalg.yield %63 : i16
    } -> tensor<1x4xi16>
    %expanded_18 = tensor.expand_shape %56 [[0], [1, 2]] output_shape [1, 4, 1] : tensor<1x4xi16> into tensor<1x4x1xi16>
    %expanded_19 = tensor.expand_shape %54 [[0, 1], [2]] output_shape [1, 4, 2] : tensor<4x2xi16> into tensor<1x4x2xi16>
    %57 = tensor.empty() : tensor<1x4x2xi16>
    %58 = linalg.generic {indexing_maps = [#map12, #map13, #map7], iterator_types = ["parallel", "parallel", "parallel"]} ins(%expanded_18, %expanded_19 : tensor<1x4x1xi16>, tensor<1x4x2xi16>) outs(%57 : tensor<1x4x2xi16>) {
    ^bb0(%in: i16, %in_20: i16, %out: i16):
      %63 = arith.muli %in, %in_20 : i16
      linalg.yield %63 : i16
    } -> tensor<1x4x2xi16>
    %59 = tensor.empty() : tensor<1x2xi32>
    %60 = linalg.fill ins(%c0_i32 : i32) outs(%59 : tensor<1x2xi32>) -> tensor<1x2xi32>
    %61 = linalg.generic {indexing_maps = [#map7, #map8], iterator_types = ["parallel", "reduction", "parallel"]} ins(%58 : tensor<1x4x2xi16>) outs(%60 : tensor<1x2xi32>) {
    ^bb0(%in: i16, %out: i32):
      %63 = arith.extsi %in : i16 to i32
      %64 = arith.addi %63, %out : i32
      linalg.yield %64 : i32
    } -> tensor<1x2xi32>
    %62 = linalg.generic {indexing_maps = [#map9, #map9, #map3], iterator_types = ["parallel", "parallel"]} ins(%61, %cst : tensor<1x2xi32>, tensor<1x2xi32>) outs(%59 : tensor<1x2xi32>) {
    ^bb0(%in: i32, %in_20: i32, %out: i32):
      %63 = arith.addi %in, %in_20 : i32
      linalg.yield %63 : i32
    } -> tensor<1x2xi32>
    return %62 : tensor<1x2xi32>
  }
}

