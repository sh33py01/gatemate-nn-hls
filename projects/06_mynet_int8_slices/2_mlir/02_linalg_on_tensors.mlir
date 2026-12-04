#map = affine_map<(d0, d1, d2, d3) -> (0, 0, d2, d3)>
#map1 = affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>
#map2 = affine_map<(d0, d1, d2, d3) -> ()>
#map3 = affine_map<(d0, d1) -> (0, d1)>
#map4 = affine_map<(d0, d1) -> (0, 0)>
#map5 = affine_map<(d0, d1) -> (d0, d1)>
#map6 = affine_map<(d0, d1) -> ()>
#map7 = affine_map<(d0, d1, d2) -> (0, d1, 0)>
#map8 = affine_map<(d0, d1, d2) -> (0, d1, d2)>
#map9 = affine_map<(d0, d1, d2) -> (d0, d1, d2)>
#map10 = affine_map<(d0, d1, d2) -> (d0, d2)>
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
    %0 = tensor.empty() : tensor<1x1x32x32xi16>
    %1 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%arg0 : tensor<1x1x32x32xi8>) outs(%0 : tensor<1x1x32x32xi16>) {
    ^bb0(%in: i8, %out: i16):
      %127 = arith.extsi %in : i8 to i16
      linalg.yield %127 : i16
    } -> tensor<1x1x32x32xi16>
    %padded = tensor.pad %1 low[0, 0, 2, 2] high[0, 0, 2, 2] {
    ^bb0(%arg1: index, %arg2: index, %arg3: index, %arg4: index):
      tensor.yield %c0_i16 : i16
    } : tensor<1x1x32x32xi16> to tensor<1x1x36x36xi16>
    %2 = tensor.empty() : tensor<1x1x5x5xi16>
    %3 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%cst_8 : tensor<1x1x5x5xi8>) outs(%2 : tensor<1x1x5x5xi16>) {
    ^bb0(%in: i8, %out: i16):
      %127 = arith.extsi %in : i8 to i16
      linalg.yield %127 : i16
    } -> tensor<1x1x5x5xi16>
    %extracted_slice = tensor.extract_slice %padded[0, 0, 0, 0] [1, 1, 16, 36] [1, 1, 2, 1] : tensor<1x1x36x36xi16> to tensor<1x1x16x36xi16>
    %extracted_slice_9 = tensor.extract_slice %extracted_slice[0, 0, 0, 0] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %collapsed = tensor.collapse_shape %3 [[0, 1, 2], [3]] : tensor<1x1x5x5xi16> into tensor<5x5xi16>
    %extracted_slice_10 = tensor.extract_slice %collapsed[0, 0] [1, 5] [1, 1] : tensor<5x5xi16> to tensor<1x5xi16>
    %collapsed_11 = tensor.collapse_shape %extracted_slice_10 [[0, 1]] : tensor<1x5xi16> into tensor<5xi16>
    %extracted_slice_12 = tensor.extract_slice %collapsed_11[0] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_13 = tensor.collapse_shape %extracted_slice_12 [] : tensor<1xi16> into tensor<i16>
    %4 = tensor.empty() : tensor<1x1x16x16xi16>
    %5 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_9, %collapsed_13 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %6 = tensor.empty() : tensor<1x1x16x16xi32>
    %7 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%5 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_14 = tensor.extract_slice %extracted_slice[0, 0, 0, 1] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_15 = tensor.extract_slice %collapsed_11[1] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_16 = tensor.collapse_shape %extracted_slice_15 [] : tensor<1xi16> into tensor<i16>
    %8 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_14, %collapsed_16 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %9 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%8 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %10 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%7, %9 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_17 = tensor.extract_slice %extracted_slice[0, 0, 0, 2] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_18 = tensor.extract_slice %collapsed_11[2] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_19 = tensor.collapse_shape %extracted_slice_18 [] : tensor<1xi16> into tensor<i16>
    %11 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_17, %collapsed_19 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %12 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%11 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %13 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%10, %12 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_20 = tensor.extract_slice %extracted_slice[0, 0, 0, 3] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_21 = tensor.extract_slice %collapsed_11[3] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_22 = tensor.collapse_shape %extracted_slice_21 [] : tensor<1xi16> into tensor<i16>
    %14 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_20, %collapsed_22 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %15 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%14 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %16 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%13, %15 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_23 = tensor.extract_slice %extracted_slice[0, 0, 0, 4] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_24 = tensor.extract_slice %collapsed_11[4] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_25 = tensor.collapse_shape %extracted_slice_24 [] : tensor<1xi16> into tensor<i16>
    %17 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_23, %collapsed_25 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %18 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%17 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %19 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%16, %18 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_26 = tensor.extract_slice %padded[0, 0, 1, 0] [1, 1, 16, 36] [1, 1, 2, 1] : tensor<1x1x36x36xi16> to tensor<1x1x16x36xi16>
    %extracted_slice_27 = tensor.extract_slice %extracted_slice_26[0, 0, 0, 0] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_28 = tensor.extract_slice %collapsed[1, 0] [1, 5] [1, 1] : tensor<5x5xi16> to tensor<1x5xi16>
    %collapsed_29 = tensor.collapse_shape %extracted_slice_28 [[0, 1]] : tensor<1x5xi16> into tensor<5xi16>
    %extracted_slice_30 = tensor.extract_slice %collapsed_29[0] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_31 = tensor.collapse_shape %extracted_slice_30 [] : tensor<1xi16> into tensor<i16>
    %20 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_27, %collapsed_31 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %21 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%20 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %22 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%19, %21 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_32 = tensor.extract_slice %extracted_slice_26[0, 0, 0, 1] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_33 = tensor.extract_slice %collapsed_29[1] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_34 = tensor.collapse_shape %extracted_slice_33 [] : tensor<1xi16> into tensor<i16>
    %23 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_32, %collapsed_34 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %24 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%23 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %25 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%22, %24 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_35 = tensor.extract_slice %extracted_slice_26[0, 0, 0, 2] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_36 = tensor.extract_slice %collapsed_29[2] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_37 = tensor.collapse_shape %extracted_slice_36 [] : tensor<1xi16> into tensor<i16>
    %26 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_35, %collapsed_37 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %27 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%26 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %28 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%25, %27 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_38 = tensor.extract_slice %extracted_slice_26[0, 0, 0, 3] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_39 = tensor.extract_slice %collapsed_29[3] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_40 = tensor.collapse_shape %extracted_slice_39 [] : tensor<1xi16> into tensor<i16>
    %29 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_38, %collapsed_40 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %30 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%29 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %31 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%28, %30 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_41 = tensor.extract_slice %extracted_slice_26[0, 0, 0, 4] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_42 = tensor.extract_slice %collapsed_29[4] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_43 = tensor.collapse_shape %extracted_slice_42 [] : tensor<1xi16> into tensor<i16>
    %32 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_41, %collapsed_43 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %33 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%32 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %34 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%31, %33 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_44 = tensor.extract_slice %padded[0, 0, 2, 0] [1, 1, 16, 36] [1, 1, 2, 1] : tensor<1x1x36x36xi16> to tensor<1x1x16x36xi16>
    %extracted_slice_45 = tensor.extract_slice %extracted_slice_44[0, 0, 0, 0] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_46 = tensor.extract_slice %collapsed[2, 0] [1, 5] [1, 1] : tensor<5x5xi16> to tensor<1x5xi16>
    %collapsed_47 = tensor.collapse_shape %extracted_slice_46 [[0, 1]] : tensor<1x5xi16> into tensor<5xi16>
    %extracted_slice_48 = tensor.extract_slice %collapsed_47[0] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_49 = tensor.collapse_shape %extracted_slice_48 [] : tensor<1xi16> into tensor<i16>
    %35 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_45, %collapsed_49 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %36 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%35 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %37 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%34, %36 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_50 = tensor.extract_slice %extracted_slice_44[0, 0, 0, 1] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_51 = tensor.extract_slice %collapsed_47[1] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_52 = tensor.collapse_shape %extracted_slice_51 [] : tensor<1xi16> into tensor<i16>
    %38 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_50, %collapsed_52 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %39 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%38 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %40 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%37, %39 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_53 = tensor.extract_slice %extracted_slice_44[0, 0, 0, 2] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_54 = tensor.extract_slice %collapsed_47[2] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_55 = tensor.collapse_shape %extracted_slice_54 [] : tensor<1xi16> into tensor<i16>
    %41 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_53, %collapsed_55 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %42 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%41 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %43 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%40, %42 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_56 = tensor.extract_slice %extracted_slice_44[0, 0, 0, 3] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_57 = tensor.extract_slice %collapsed_47[3] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_58 = tensor.collapse_shape %extracted_slice_57 [] : tensor<1xi16> into tensor<i16>
    %44 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_56, %collapsed_58 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %45 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%44 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %46 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%43, %45 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_59 = tensor.extract_slice %extracted_slice_44[0, 0, 0, 4] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_60 = tensor.extract_slice %collapsed_47[4] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_61 = tensor.collapse_shape %extracted_slice_60 [] : tensor<1xi16> into tensor<i16>
    %47 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_59, %collapsed_61 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %48 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%47 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %49 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%46, %48 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_62 = tensor.extract_slice %padded[0, 0, 3, 0] [1, 1, 16, 36] [1, 1, 2, 1] : tensor<1x1x36x36xi16> to tensor<1x1x16x36xi16>
    %extracted_slice_63 = tensor.extract_slice %extracted_slice_62[0, 0, 0, 0] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_64 = tensor.extract_slice %collapsed[3, 0] [1, 5] [1, 1] : tensor<5x5xi16> to tensor<1x5xi16>
    %collapsed_65 = tensor.collapse_shape %extracted_slice_64 [[0, 1]] : tensor<1x5xi16> into tensor<5xi16>
    %extracted_slice_66 = tensor.extract_slice %collapsed_65[0] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_67 = tensor.collapse_shape %extracted_slice_66 [] : tensor<1xi16> into tensor<i16>
    %50 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_63, %collapsed_67 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %51 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%50 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %52 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%49, %51 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_68 = tensor.extract_slice %extracted_slice_62[0, 0, 0, 1] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_69 = tensor.extract_slice %collapsed_65[1] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_70 = tensor.collapse_shape %extracted_slice_69 [] : tensor<1xi16> into tensor<i16>
    %53 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_68, %collapsed_70 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %54 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%53 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %55 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%52, %54 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_71 = tensor.extract_slice %extracted_slice_62[0, 0, 0, 2] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_72 = tensor.extract_slice %collapsed_65[2] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_73 = tensor.collapse_shape %extracted_slice_72 [] : tensor<1xi16> into tensor<i16>
    %56 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_71, %collapsed_73 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %57 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%56 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %58 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%55, %57 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_74 = tensor.extract_slice %extracted_slice_62[0, 0, 0, 3] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_75 = tensor.extract_slice %collapsed_65[3] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_76 = tensor.collapse_shape %extracted_slice_75 [] : tensor<1xi16> into tensor<i16>
    %59 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_74, %collapsed_76 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %60 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%59 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %61 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%58, %60 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_77 = tensor.extract_slice %extracted_slice_62[0, 0, 0, 4] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_78 = tensor.extract_slice %collapsed_65[4] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_79 = tensor.collapse_shape %extracted_slice_78 [] : tensor<1xi16> into tensor<i16>
    %62 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_77, %collapsed_79 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %63 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%62 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %64 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%61, %63 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_80 = tensor.extract_slice %padded[0, 0, 4, 0] [1, 1, 16, 36] [1, 1, 2, 1] : tensor<1x1x36x36xi16> to tensor<1x1x16x36xi16>
    %extracted_slice_81 = tensor.extract_slice %extracted_slice_80[0, 0, 0, 0] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_82 = tensor.extract_slice %collapsed[4, 0] [1, 5] [1, 1] : tensor<5x5xi16> to tensor<1x5xi16>
    %collapsed_83 = tensor.collapse_shape %extracted_slice_82 [[0, 1]] : tensor<1x5xi16> into tensor<5xi16>
    %extracted_slice_84 = tensor.extract_slice %collapsed_83[0] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_85 = tensor.collapse_shape %extracted_slice_84 [] : tensor<1xi16> into tensor<i16>
    %65 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_81, %collapsed_85 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %66 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%65 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %67 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%64, %66 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_86 = tensor.extract_slice %extracted_slice_80[0, 0, 0, 1] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_87 = tensor.extract_slice %collapsed_83[1] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_88 = tensor.collapse_shape %extracted_slice_87 [] : tensor<1xi16> into tensor<i16>
    %68 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_86, %collapsed_88 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %69 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%68 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %70 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%67, %69 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_89 = tensor.extract_slice %extracted_slice_80[0, 0, 0, 2] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_90 = tensor.extract_slice %collapsed_83[2] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_91 = tensor.collapse_shape %extracted_slice_90 [] : tensor<1xi16> into tensor<i16>
    %71 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_89, %collapsed_91 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %72 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%71 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %73 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%70, %72 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_92 = tensor.extract_slice %extracted_slice_80[0, 0, 0, 3] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_93 = tensor.extract_slice %collapsed_83[3] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_94 = tensor.collapse_shape %extracted_slice_93 [] : tensor<1xi16> into tensor<i16>
    %74 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_92, %collapsed_94 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %75 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%74 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %76 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%73, %75 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %extracted_slice_95 = tensor.extract_slice %extracted_slice_80[0, 0, 0, 4] [1, 1, 16, 16] [1, 1, 1, 2] : tensor<1x1x16x36xi16> to tensor<1x1x16x16xi16>
    %extracted_slice_96 = tensor.extract_slice %collapsed_83[4] [1] [1] : tensor<5xi16> to tensor<1xi16>
    %collapsed_97 = tensor.collapse_shape %extracted_slice_96 [] : tensor<1xi16> into tensor<i16>
    %77 = linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%extracted_slice_95, %collapsed_97 : tensor<1x1x16x16xi16>, tensor<i16>) outs(%4 : tensor<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x1x16x16xi16>
    %78 = linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%77 : tensor<1x1x16x16xi16>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %79 = linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%76, %78 : tensor<1x1x16x16xi32>, tensor<1x1x16x16xi32>) outs(%6 : tensor<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x1x16x16xi32>
    %collapsed_98 = tensor.collapse_shape %79 [[0], [1, 2, 3]] : tensor<1x1x16x16xi32> into tensor<1x256xi32>
    %80 = tensor.empty() : tensor<1x256xi32>
    %81 = linalg.generic {indexing_maps = [#map3, #map4, #map5], iterator_types = ["parallel", "parallel"]} ins(%collapsed_98, %cst_7 : tensor<1x256xi32>, tensor<1x1xi32>) outs(%80 : tensor<1x256xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x256xi32>
    %82 = linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%81 : tensor<1x256xi32>) outs(%80 : tensor<1x256xi32>) {
    ^bb0(%in: i32, %out: i32):
      %127 = arith.cmpi sgt, %in, %c0_i32 : i32
      %128 = arith.select %127, %in, %c0_i32 : i32
      linalg.yield %128 : i32
    } -> tensor<1x256xi32>
    %83 = linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%82, %cst_6 : tensor<1x256xi32>, tensor<i32>) outs(%80 : tensor<1x256xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.divsi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x256xi32>
    %84 = linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%83, %cst_5 : tensor<1x256xi32>, tensor<i32>) outs(%80 : tensor<1x256xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.cmpi slt, %in, %in_104 : i32
      %128 = arith.select %127, %in, %in_104 : i32
      linalg.yield %128 : i32
    } -> tensor<1x256xi32>
    %85 = tensor.empty() : tensor<1x256xi8>
    %86 = linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%84 : tensor<1x256xi32>) outs(%85 : tensor<1x256xi8>) {
    ^bb0(%in: i32, %out: i8):
      %127 = arith.trunci %in : i32 to i8
      linalg.yield %127 : i8
    } -> tensor<1x256xi8>
    %87 = tensor.empty() : tensor<256x8xi16>
    %88 = linalg.generic {indexing_maps = [#map5, #map5], iterator_types = ["parallel", "parallel"]} ins(%cst_4 : tensor<256x8xi8>) outs(%87 : tensor<256x8xi16>) {
    ^bb0(%in: i8, %out: i16):
      %127 = arith.extsi %in : i8 to i16
      linalg.yield %127 : i16
    } -> tensor<256x8xi16>
    %89 = tensor.empty() : tensor<1x256xi16>
    %90 = linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%86 : tensor<1x256xi8>) outs(%89 : tensor<1x256xi16>) {
    ^bb0(%in: i8, %out: i16):
      %127 = arith.extsi %in : i8 to i16
      linalg.yield %127 : i16
    } -> tensor<1x256xi16>
    %expanded = tensor.expand_shape %90 [[0], [1, 2]] output_shape [1, 256, 1] : tensor<1x256xi16> into tensor<1x256x1xi16>
    %expanded_99 = tensor.expand_shape %88 [[0, 1], [2]] output_shape [1, 256, 8] : tensor<256x8xi16> into tensor<1x256x8xi16>
    %91 = tensor.empty() : tensor<1x256x8xi16>
    %92 = linalg.generic {indexing_maps = [#map7, #map8, #map9], iterator_types = ["parallel", "parallel", "parallel"]} ins(%expanded, %expanded_99 : tensor<1x256x1xi16>, tensor<1x256x8xi16>) outs(%91 : tensor<1x256x8xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x256x8xi16>
    %93 = tensor.empty() : tensor<1x8xi32>
    %94 = linalg.fill ins(%c0_i32 : i32) outs(%93 : tensor<1x8xi32>) -> tensor<1x8xi32>
    %95 = linalg.generic {indexing_maps = [#map9, #map10], iterator_types = ["parallel", "reduction", "parallel"]} ins(%92 : tensor<1x256x8xi16>) outs(%94 : tensor<1x8xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      %128 = arith.addi %127, %out : i32
      linalg.yield %128 : i32
    } -> tensor<1x8xi32>
    %96 = linalg.generic {indexing_maps = [#map3, #map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%95, %cst_3 : tensor<1x8xi32>, tensor<1x8xi32>) outs(%93 : tensor<1x8xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x8xi32>
    %97 = linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%96 : tensor<1x8xi32>) outs(%93 : tensor<1x8xi32>) {
    ^bb0(%in: i32, %out: i32):
      %127 = arith.cmpi sgt, %in, %c0_i32 : i32
      %128 = arith.select %127, %in, %c0_i32 : i32
      linalg.yield %128 : i32
    } -> tensor<1x8xi32>
    %98 = linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%97, %cst_6 : tensor<1x8xi32>, tensor<i32>) outs(%93 : tensor<1x8xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.divsi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x8xi32>
    %99 = linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%98, %cst_5 : tensor<1x8xi32>, tensor<i32>) outs(%93 : tensor<1x8xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.cmpi slt, %in, %in_104 : i32
      %128 = arith.select %127, %in, %in_104 : i32
      linalg.yield %128 : i32
    } -> tensor<1x8xi32>
    %100 = tensor.empty() : tensor<1x8xi8>
    %101 = linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%99 : tensor<1x8xi32>) outs(%100 : tensor<1x8xi8>) {
    ^bb0(%in: i32, %out: i8):
      %127 = arith.trunci %in : i32 to i8
      linalg.yield %127 : i8
    } -> tensor<1x8xi8>
    %102 = tensor.empty() : tensor<8x4xi16>
    %103 = linalg.generic {indexing_maps = [#map5, #map5], iterator_types = ["parallel", "parallel"]} ins(%cst_2 : tensor<8x4xi8>) outs(%102 : tensor<8x4xi16>) {
    ^bb0(%in: i8, %out: i16):
      %127 = arith.extsi %in : i8 to i16
      linalg.yield %127 : i16
    } -> tensor<8x4xi16>
    %104 = tensor.empty() : tensor<1x8xi16>
    %105 = linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%101 : tensor<1x8xi8>) outs(%104 : tensor<1x8xi16>) {
    ^bb0(%in: i8, %out: i16):
      %127 = arith.extsi %in : i8 to i16
      linalg.yield %127 : i16
    } -> tensor<1x8xi16>
    %expanded_100 = tensor.expand_shape %105 [[0], [1, 2]] output_shape [1, 8, 1] : tensor<1x8xi16> into tensor<1x8x1xi16>
    %expanded_101 = tensor.expand_shape %103 [[0, 1], [2]] output_shape [1, 8, 4] : tensor<8x4xi16> into tensor<1x8x4xi16>
    %106 = tensor.empty() : tensor<1x8x4xi16>
    %107 = linalg.generic {indexing_maps = [#map7, #map8, #map9], iterator_types = ["parallel", "parallel", "parallel"]} ins(%expanded_100, %expanded_101 : tensor<1x8x1xi16>, tensor<1x8x4xi16>) outs(%106 : tensor<1x8x4xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x8x4xi16>
    %108 = tensor.empty() : tensor<1x4xi32>
    %109 = linalg.fill ins(%c0_i32 : i32) outs(%108 : tensor<1x4xi32>) -> tensor<1x4xi32>
    %110 = linalg.generic {indexing_maps = [#map9, #map10], iterator_types = ["parallel", "reduction", "parallel"]} ins(%107 : tensor<1x8x4xi16>) outs(%109 : tensor<1x4xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      %128 = arith.addi %127, %out : i32
      linalg.yield %128 : i32
    } -> tensor<1x4xi32>
    %111 = linalg.generic {indexing_maps = [#map3, #map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%110, %cst_1 : tensor<1x4xi32>, tensor<1x4xi32>) outs(%108 : tensor<1x4xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x4xi32>
    %112 = linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%111 : tensor<1x4xi32>) outs(%108 : tensor<1x4xi32>) {
    ^bb0(%in: i32, %out: i32):
      %127 = arith.cmpi sgt, %in, %c0_i32 : i32
      %128 = arith.select %127, %in, %c0_i32 : i32
      linalg.yield %128 : i32
    } -> tensor<1x4xi32>
    %113 = linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%112, %cst_6 : tensor<1x4xi32>, tensor<i32>) outs(%108 : tensor<1x4xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.divsi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x4xi32>
    %114 = linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%113, %cst_5 : tensor<1x4xi32>, tensor<i32>) outs(%108 : tensor<1x4xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.cmpi slt, %in, %in_104 : i32
      %128 = arith.select %127, %in, %in_104 : i32
      linalg.yield %128 : i32
    } -> tensor<1x4xi32>
    %115 = tensor.empty() : tensor<1x4xi8>
    %116 = linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%114 : tensor<1x4xi32>) outs(%115 : tensor<1x4xi8>) {
    ^bb0(%in: i32, %out: i8):
      %127 = arith.trunci %in : i32 to i8
      linalg.yield %127 : i8
    } -> tensor<1x4xi8>
    %117 = tensor.empty() : tensor<4x2xi16>
    %118 = linalg.generic {indexing_maps = [#map5, #map5], iterator_types = ["parallel", "parallel"]} ins(%cst_0 : tensor<4x2xi8>) outs(%117 : tensor<4x2xi16>) {
    ^bb0(%in: i8, %out: i16):
      %127 = arith.extsi %in : i8 to i16
      linalg.yield %127 : i16
    } -> tensor<4x2xi16>
    %119 = tensor.empty() : tensor<1x4xi16>
    %120 = linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%116 : tensor<1x4xi8>) outs(%119 : tensor<1x4xi16>) {
    ^bb0(%in: i8, %out: i16):
      %127 = arith.extsi %in : i8 to i16
      linalg.yield %127 : i16
    } -> tensor<1x4xi16>
    %expanded_102 = tensor.expand_shape %120 [[0], [1, 2]] output_shape [1, 4, 1] : tensor<1x4xi16> into tensor<1x4x1xi16>
    %expanded_103 = tensor.expand_shape %118 [[0, 1], [2]] output_shape [1, 4, 2] : tensor<4x2xi16> into tensor<1x4x2xi16>
    %121 = tensor.empty() : tensor<1x4x2xi16>
    %122 = linalg.generic {indexing_maps = [#map7, #map8, #map9], iterator_types = ["parallel", "parallel", "parallel"]} ins(%expanded_102, %expanded_103 : tensor<1x4x1xi16>, tensor<1x4x2xi16>) outs(%121 : tensor<1x4x2xi16>) {
    ^bb0(%in: i16, %in_104: i16, %out: i16):
      %127 = arith.muli %in, %in_104 : i16
      linalg.yield %127 : i16
    } -> tensor<1x4x2xi16>
    %123 = tensor.empty() : tensor<1x2xi32>
    %124 = linalg.fill ins(%c0_i32 : i32) outs(%123 : tensor<1x2xi32>) -> tensor<1x2xi32>
    %125 = linalg.generic {indexing_maps = [#map9, #map10], iterator_types = ["parallel", "reduction", "parallel"]} ins(%122 : tensor<1x4x2xi16>) outs(%124 : tensor<1x2xi32>) {
    ^bb0(%in: i16, %out: i32):
      %127 = arith.extsi %in : i16 to i32
      %128 = arith.addi %127, %out : i32
      linalg.yield %128 : i32
    } -> tensor<1x2xi32>
    %126 = linalg.generic {indexing_maps = [#map3, #map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%125, %cst : tensor<1x2xi32>, tensor<1x2xi32>) outs(%123 : tensor<1x2xi32>) {
    ^bb0(%in: i32, %in_104: i32, %out: i32):
      %127 = arith.addi %in, %in_104 : i32
      linalg.yield %127 : i32
    } -> tensor<1x2xi32>
    return %126 : tensor<1x2xi32>
  }
}

