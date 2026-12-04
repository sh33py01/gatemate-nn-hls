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
#prep_id4 = affine_map<(d0, d1, d2, d3) -> (d0, d1, d2, d3)>
module attributes {torch.debug_module_name = "MyNetNarrow"} {
  memref.global "private" constant @__constant_1x1x5x5xi8 : memref<1x1x5x5xi8> = dense<[[[[21, 22, -36, -56, -79], [17, 25, -6, -27, -48], [24, 31, -25, -53, -43], [24, 39, -5, -75, -39], [31, 33, -25, -18, -5]]]]> {alignment = 64 : i64}
  memref.global "private" constant @__constant_1x1xi32 : memref<1x1xi32> = dense<400> {alignment = 64 : i64}
  memref.global "private" constant @__constant_xi32_0 : memref<i32> = dense<128> {alignment = 64 : i64}
  memref.global "private" constant @__constant_xi32 : memref<i32> = dense<127> {alignment = 64 : i64}
  memref.global "private" constant @__constant_256x8xi8 : memref<256x8xi8> = dense<"0x06FFFE04FC01FA06F70D0101FA00F3FBF908FC0002FF00FFFC0D01FF0307F702FB04FE03F60EFA020509FC03FD05F5FEF90401080406F7F9FB0606010000FFFFF901FA0B0408F404F70900FFFB0BF708FA09FD05F9FE01FA0506080C0401F7050204F80D010CF8F90201F8000508F9F9FF0C0806FA06FFFCFA05F5FEF80DEFF900080304FC03FE06F7030003F600FFFCF902FF0700FEFC08FA07FFFE030BFD0803010703FF06F60003070109FD020109FB04FB0501000301FEFDFC1AF8FBFF070502002305F8FB1008FF0D28F5F00A1404FB082AF6F9121101F7131FFBF4101204FA021A04F70B12FA05FE08FE010107000807040009F909F80503FFF806F8FAF908080700060506FA0B0502FC08FCFE0202FE070101F5050205FE010309FBFEF90805FA010CFDFE000A03EEFD14F6FA0210EBF0FD06F103FD1DD2F3F80AE903FE1BD7FFFB18E5F7FF19F0140313D9EE030C0318FD0FF2F405FB100F05020E12F8F40C14FBE9141FFCFD0A0CFB02051202090004FE0DF6FD0503FB06F610FAFA05FE0308FD03FE0406FF0408FD0DFD04000A0B0CFDFFFA08F8001508FCFC010900F017FE0406F904FAF3110003F91306F6FDF8FFF8EE2619050BEE0901E7152C0511E511F7E60321F80DF819F7FFFA080101FD10000AF0FCFBFE0F05FE0DF7F7FB070CFBFA0CEDF5FBFE12E1F60100ED02F407F9FAFB0805FA0B00FD000D00F80109FC0DF60003FF020909FEF60A00FB04F20C15FEF1030D03EF1E13F8F70103F9ED2DFCF6050100FCEF2C03FC00020306E52BF4FCFD06FF02EE1FE7F6F5EBFEFAF9FBCEF8F3F902FE0100CDFF04F50A090A09E9F622FCF20511FDECFC18FEE6FB0A00E7F81DF1DFFD10FBDBF813EBDDF7F60EE9000907FAFEFC0401F70BF6FFF8FE0807F704F806F80B03050202F506FEF71110FFF3020D01F02FF60506FFFBFBE33FD7FB0406EE04D82DDEFA0FFDF0FBDF2DDAFD0FC0E608D22ED6FEFADFDF02E504BC03ED02FCF80AEAC3F9F2F405FC10EBDFFD1CF4EBFF1AEADC0124E9E0001EE7E1F932E8D7FF1FDBCFF921E9D40211FBF6010BFD03FF0B030CF6FFF8FEFA0B0403FFFD0106020A0108F708FD08F7FF0EFE0103F2FFF9F411E4F70EF8EFFB0409CC021EFAE7FA0111E3F607D2FAFDEE12E9F7F9CBFCFBF314F801EC01FDFFF308E707EC0D0D040CF3E2F7F8FF1BFC07FFE6FA19F7F5FF0D0CEF0520F4EB0509FDF2FD20F7E2FD12EDE60112F2EDFF13E407F614F2FDFE02FD06FBFEFA0200FF0501F9FF00FC040AFFFE0408F9F8060B0AF4010CFFF70411F0F3F811FCF20617E20AFF0FF700FD0CF608FEF9E30DF80403FFFBFA01FAFAFD0CF3F90B1EE605FEFCE1FE122CE5FF0C0AE40711EDF7FA0A06E6F80FFEEBF7FF00F1F807F4F1F90012F7FB02FAEAF703FC01FFFD04FFFD0BF513000CF103030E05F7FE08F9FE03000000FB000305F7040709F902FC08040FFA0CFC050208F920E925FB050303FB1DD82F040D0C05FB09F8FCF6121705FD17E1FBFA1023F1FD0DF0F4F81710DAF618EBEFFF1912E1F90815EC0403F406FD000E010507FFFFFDF50809F6FF02FEFBF70E10FDF5120401F8092202F10819F8FB102601F2F91AFE06F4F00408EBF50503000DFD0A01FEFBFE01FFF80AF80A0702FE1D03FF080F031CEC36FBFE0E14F610F039020D200A0214ED0AFC080CFBFD15F613020E01EDFA06FA290509D0EB04020402050CF4F1F9000B0CF608FE1102031222FBFF0506FDF60B13FBF70F0605FC0716F9F1131400F2001F06EDF51102E51A1CFDEAFE190106F3F0F809EEFCFC03030CFA09FB02FD08040CF9060001FAF8FB2501F81517041AEF1FF7FC1016030EE914F7090F0B030400FBF608F1FDF804F7FD010EDD01FDFCFB210207C904F70A080FF907FDFEFB0E060BFFF80E0DFDFC160105F3140C00040613FFF81010FAF7FF20FCFB090DFFF6101AFEF3EE0FFFF60716FDFFF20D0411F2FD0116EFF4F8FE090AF80404FFF9FF020A01FC040BFCF6022A02F7132005FC020BF9FA1E1EFB0FF5E404010B1304FFF6E106F6DA0E00000302FBF6E026FFF705F9FCF21618FFED0FEA02EF341A00DE23EEF8F41A0B03F30FF701020A0EFEF2110500EF0C0AFFF9141103F1030CFFF21613F6F4F315F8070809F702F7FAFA09F8F80105F10205080001000BFDFEF8FA0A08F601FE0900F1081BF9F416190AF21702F6E81A1C05E413E4F9EF0C1D01F515DCFBF6FD00F7E912B50502FFE101EB12AFFC0424EFF9DC2AD0030325D8FFF318E805041AF5FDF0160501F52A0BFCF11712F6F11216FFF31E1002F3021106ED1A1600EB0512FF0603060401FC02060605F9F602F4FD030306070202F90AFA05FF0004FCFB0003FC0D0CF6F7070DFCE81CFDFEF90D10FEE923E905F30C0704E826EDF8F8150300EC22EE000713F004FE0EFC010D1FF1FF0EFB1E01FB2D04FE0E002B05F6321902FFFF280400281CF7000C1A04F60B1805F1131AFCE6041BF8FC091404F5FF0DFF0B020EF6030201FD0303FFF906F4FDFA07FA03FC0BFB09FF090808FB04F60A05FE0A09050AF707FCFD0EED010AF5F6F9F41BDB0313E5E7FAFE1DEB030FF1DEF5F0120CF8FA0CFD03FF021DFD010C07FC0CFE22FF01160DF9FC051EFFF61917FA0DFA17010F0A0803040421FAF6090E03030A1DFBFD050E05FE020E0404020A01080905FB04FE09FC06FAFDF80FF905FC0709070304F8FD01FFF90803FFFF050500FA00FB01F705010305FEFC0CFC01FA11FEF0F70AEFF7FA08FCF3F712EEF5F60BF5EA0017EDF60009F6F8FA12F8FCF90C00F40408F5F3F70700F6F70703FC05FF0309FC0100FCF9FF030AFEFD03FFFDFF010E01FEFF050105040A04FE0208FF0309FF030603FCF900030A0107FE07"> {alignment = 64 : i64}
  memref.global "private" constant @__constant_1x8xi32 : memref<1x8xi32> = dense<[[40, 0, 24, 32, -8, 0, -40, -8]]> {alignment = 64 : i64}
  memref.global "private" constant @__constant_8x4xi8 : memref<8x4xi8> = dense<[[-37, -34, -35, 7], [51, -69, 56, -9], [-8, 69, -54, 44], [-13, -103, -2, 65], [-24, -8, -4, 8], [56, -6, -11, -11], [-93, 30, 1, 50], [-47, 1, 75, 72]]> {alignment = 64 : i64}
  memref.global "private" constant @__constant_1x4xi32 : memref<1x4xi32> = dense<[[80, -8, -240, -112]]> {alignment = 64 : i64}
  memref.global "private" constant @__constant_4x2xi8 : memref<4x2xi8> = dense<[[94, -91], [96, -103], [69, -92], [-4, 62]]> {alignment = 64 : i64}
  memref.global "private" constant @__constant_1x2xi32 : memref<1x2xi32> = dense<[[352, 376]]> {alignment = 64 : i64}
  memref.global "private" @global_seed : memref<i64> = dense<0>
  func.func @forward(%arg0: memref<1x1x32x32xi8>, %arg1: memref<1x2xi32>) {
    soda.launch {
    %c0_i16 = arith.constant 0 : i16
    %c0_i32 = arith.constant 0 : i32
    %0 = memref.get_global @__constant_1x2xi32 : memref<1x2xi32>
    %1 = memref.get_global @__constant_4x2xi8 : memref<4x2xi8>
    %2 = memref.get_global @__constant_1x4xi32 : memref<1x4xi32>
    %3 = memref.get_global @__constant_8x4xi8 : memref<8x4xi8>
    %4 = memref.get_global @__constant_1x8xi32 : memref<1x8xi32>
    %5 = memref.get_global @__constant_256x8xi8 : memref<256x8xi8>
    %6 = memref.get_global @__constant_xi32 : memref<i32>
    %7 = memref.get_global @__constant_xi32_0 : memref<i32>
    %8 = memref.get_global @__constant_1x1xi32 : memref<1x1xi32>
    %9 = memref.get_global @__constant_1x1x5x5xi8 : memref<1x1x5x5xi8>
    %alloc = memref.alloc() {alignment = 64 : i64} : memref<1x1x32x32xi16>
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%arg0 : memref<1x1x32x32xi8>) outs(%alloc : memref<1x1x32x32xi16>) {
    ^bb0(%in: i8, %out: i16):
      %10 = arith.extsi %in : i8 to i16
      linalg.yield %10 : i16
    }
    %alloc_0 = memref.alloc() {alignment = 64 : i64} : memref<1x1x36x36xi16>
    linalg.fill ins(%c0_i16 : i16) outs(%alloc_0 : memref<1x1x36x36xi16>)
    %subview = memref.subview %alloc_0[0, 0, 2, 2] [1, 1, 32, 32] [1, 1, 1, 1] : memref<1x1x36x36xi16> to memref<1x1x32x32xi16, strided<[1296, 1296, 36, 1], offset: 74>>
    linalg.generic {indexing_maps = [#prep_id4, #prep_id4], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc : memref<1x1x32x32xi16>) outs(%subview : memref<1x1x32x32xi16, strided<[1296, 1296, 36, 1], offset: 74>>) {
    ^bb0(%prep_in: i16, %prep_out: i16):
      linalg.yield %prep_in : i16
    }
    %alloc_1 = memref.alloc() {alignment = 64 : i64} : memref<1x1x5x5xi16>
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%9 : memref<1x1x5x5xi8>) outs(%alloc_1 : memref<1x1x5x5xi16>) {
    ^bb0(%in: i8, %out: i16):
      %10 = arith.extsi %in : i8 to i16
      linalg.yield %10 : i16
    }
    %subview_2 = memref.subview %alloc_0[0, 0, 0, 0] [1, 1, 16, 36] [1, 1, 2, 1] : memref<1x1x36x36xi16> to memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1]>>
    %subview_3 = memref.subview %subview_2[0, 0, 0, 0] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1]>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2]>>
    %collapse_shape = memref.collapse_shape %alloc_1 [[0, 1, 2], [3]] : memref<1x1x5x5xi16> into memref<5x5xi16>
    %subview_4 = memref.subview %collapse_shape[0, 0] [1, 5] [1, 1] : memref<5x5xi16> to memref<1x5xi16, strided<[5, 1]>>
    %collapse_shape_5 = memref.collapse_shape %subview_4 [[0, 1]] : memref<1x5xi16, strided<[5, 1]>> into memref<5xi16, strided<[1]>>
    %subview_6 = memref.subview %collapse_shape_5[0] [1] [1] : memref<5xi16, strided<[1]>> to memref<1xi16, strided<[1]>>
    %collapse_shape_7 = memref.collapse_shape %subview_6 [] : memref<1xi16, strided<[1]>> into memref<i16>
    %alloc_8 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi16>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_3, %collapse_shape_7 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2]>>, memref<i16>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    %alloc_9 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    %alloc_10 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_10 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %subview_11 = memref.subview %subview_2[0, 0, 0, 1] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1]>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 1>>
    %subview_12 = memref.subview %collapse_shape_5[1] [1] [1] : memref<5xi16, strided<[1]>> to memref<1xi16, strided<[1], offset: 1>>
    %collapse_shape_13 = memref.collapse_shape %subview_12 [] : memref<1xi16, strided<[1], offset: 1>> into memref<i16, strided<[], offset: 1>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_11, %collapse_shape_13 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 1>>, memref<i16, strided<[], offset: 1>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_14 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_10, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_14 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_15 = memref.subview %subview_2[0, 0, 0, 2] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1]>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 2>>
    %subview_16 = memref.subview %collapse_shape_5[2] [1] [1] : memref<5xi16, strided<[1]>> to memref<1xi16, strided<[1], offset: 2>>
    %collapse_shape_17 = memref.collapse_shape %subview_16 [] : memref<1xi16, strided<[1], offset: 2>> into memref<i16, strided<[], offset: 2>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_15, %collapse_shape_17 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 2>>, memref<i16, strided<[], offset: 2>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_18 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_14, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_18 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_19 = memref.subview %subview_2[0, 0, 0, 3] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1]>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 3>>
    %subview_20 = memref.subview %collapse_shape_5[3] [1] [1] : memref<5xi16, strided<[1]>> to memref<1xi16, strided<[1], offset: 3>>
    %collapse_shape_21 = memref.collapse_shape %subview_20 [] : memref<1xi16, strided<[1], offset: 3>> into memref<i16, strided<[], offset: 3>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_19, %collapse_shape_21 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 3>>, memref<i16, strided<[], offset: 3>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_22 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_18, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_22 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_23 = memref.subview %subview_2[0, 0, 0, 4] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1]>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 4>>
    %subview_24 = memref.subview %collapse_shape_5[4] [1] [1] : memref<5xi16, strided<[1]>> to memref<1xi16, strided<[1], offset: 4>>
    %collapse_shape_25 = memref.collapse_shape %subview_24 [] : memref<1xi16, strided<[1], offset: 4>> into memref<i16, strided<[], offset: 4>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_23, %collapse_shape_25 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 4>>, memref<i16, strided<[], offset: 4>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_26 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_22, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_26 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_27 = memref.subview %alloc_0[0, 0, 1, 0] [1, 1, 16, 36] [1, 1, 2, 1] : memref<1x1x36x36xi16> to memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 36>>
    %subview_28 = memref.subview %subview_27[0, 0, 0, 0] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 36>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 36>>
    %subview_29 = memref.subview %collapse_shape[1, 0] [1, 5] [1, 1] : memref<5x5xi16> to memref<1x5xi16, strided<[5, 1], offset: 5>>
    %collapse_shape_30 = memref.collapse_shape %subview_29 [[0, 1]] : memref<1x5xi16, strided<[5, 1], offset: 5>> into memref<5xi16, strided<[1], offset: 5>>
    %subview_31 = memref.subview %collapse_shape_30[0] [1] [1] : memref<5xi16, strided<[1], offset: 5>> to memref<1xi16, strided<[1], offset: 5>>
    %collapse_shape_32 = memref.collapse_shape %subview_31 [] : memref<1xi16, strided<[1], offset: 5>> into memref<i16, strided<[], offset: 5>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_28, %collapse_shape_32 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 36>>, memref<i16, strided<[], offset: 5>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_33 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_26, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_33 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_34 = memref.subview %subview_27[0, 0, 0, 1] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 36>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 37>>
    %subview_35 = memref.subview %collapse_shape_30[1] [1] [1] : memref<5xi16, strided<[1], offset: 5>> to memref<1xi16, strided<[1], offset: 6>>
    %collapse_shape_36 = memref.collapse_shape %subview_35 [] : memref<1xi16, strided<[1], offset: 6>> into memref<i16, strided<[], offset: 6>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_34, %collapse_shape_36 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 37>>, memref<i16, strided<[], offset: 6>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_37 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_33, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_37 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_38 = memref.subview %subview_27[0, 0, 0, 2] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 36>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 38>>
    %subview_39 = memref.subview %collapse_shape_30[2] [1] [1] : memref<5xi16, strided<[1], offset: 5>> to memref<1xi16, strided<[1], offset: 7>>
    %collapse_shape_40 = memref.collapse_shape %subview_39 [] : memref<1xi16, strided<[1], offset: 7>> into memref<i16, strided<[], offset: 7>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_38, %collapse_shape_40 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 38>>, memref<i16, strided<[], offset: 7>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_41 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_37, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_41 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_42 = memref.subview %subview_27[0, 0, 0, 3] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 36>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 39>>
    %subview_43 = memref.subview %collapse_shape_30[3] [1] [1] : memref<5xi16, strided<[1], offset: 5>> to memref<1xi16, strided<[1], offset: 8>>
    %collapse_shape_44 = memref.collapse_shape %subview_43 [] : memref<1xi16, strided<[1], offset: 8>> into memref<i16, strided<[], offset: 8>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_42, %collapse_shape_44 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 39>>, memref<i16, strided<[], offset: 8>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_45 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_41, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_45 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_46 = memref.subview %subview_27[0, 0, 0, 4] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 36>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 40>>
    %subview_47 = memref.subview %collapse_shape_30[4] [1] [1] : memref<5xi16, strided<[1], offset: 5>> to memref<1xi16, strided<[1], offset: 9>>
    %collapse_shape_48 = memref.collapse_shape %subview_47 [] : memref<1xi16, strided<[1], offset: 9>> into memref<i16, strided<[], offset: 9>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_46, %collapse_shape_48 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 40>>, memref<i16, strided<[], offset: 9>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_49 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_45, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_49 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_50 = memref.subview %alloc_0[0, 0, 2, 0] [1, 1, 16, 36] [1, 1, 2, 1] : memref<1x1x36x36xi16> to memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 72>>
    %subview_51 = memref.subview %subview_50[0, 0, 0, 0] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 72>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 72>>
    %subview_52 = memref.subview %collapse_shape[2, 0] [1, 5] [1, 1] : memref<5x5xi16> to memref<1x5xi16, strided<[5, 1], offset: 10>>
    %collapse_shape_53 = memref.collapse_shape %subview_52 [[0, 1]] : memref<1x5xi16, strided<[5, 1], offset: 10>> into memref<5xi16, strided<[1], offset: 10>>
    %subview_54 = memref.subview %collapse_shape_53[0] [1] [1] : memref<5xi16, strided<[1], offset: 10>> to memref<1xi16, strided<[1], offset: 10>>
    %collapse_shape_55 = memref.collapse_shape %subview_54 [] : memref<1xi16, strided<[1], offset: 10>> into memref<i16, strided<[], offset: 10>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_51, %collapse_shape_55 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 72>>, memref<i16, strided<[], offset: 10>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_56 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_49, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_56 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_57 = memref.subview %subview_50[0, 0, 0, 1] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 72>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 73>>
    %subview_58 = memref.subview %collapse_shape_53[1] [1] [1] : memref<5xi16, strided<[1], offset: 10>> to memref<1xi16, strided<[1], offset: 11>>
    %collapse_shape_59 = memref.collapse_shape %subview_58 [] : memref<1xi16, strided<[1], offset: 11>> into memref<i16, strided<[], offset: 11>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_57, %collapse_shape_59 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 73>>, memref<i16, strided<[], offset: 11>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_60 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_56, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_60 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_61 = memref.subview %subview_50[0, 0, 0, 2] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 72>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 74>>
    %subview_62 = memref.subview %collapse_shape_53[2] [1] [1] : memref<5xi16, strided<[1], offset: 10>> to memref<1xi16, strided<[1], offset: 12>>
    %collapse_shape_63 = memref.collapse_shape %subview_62 [] : memref<1xi16, strided<[1], offset: 12>> into memref<i16, strided<[], offset: 12>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_61, %collapse_shape_63 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 74>>, memref<i16, strided<[], offset: 12>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_64 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_60, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_64 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_65 = memref.subview %subview_50[0, 0, 0, 3] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 72>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 75>>
    %subview_66 = memref.subview %collapse_shape_53[3] [1] [1] : memref<5xi16, strided<[1], offset: 10>> to memref<1xi16, strided<[1], offset: 13>>
    %collapse_shape_67 = memref.collapse_shape %subview_66 [] : memref<1xi16, strided<[1], offset: 13>> into memref<i16, strided<[], offset: 13>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_65, %collapse_shape_67 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 75>>, memref<i16, strided<[], offset: 13>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_68 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_64, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_68 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_69 = memref.subview %subview_50[0, 0, 0, 4] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 72>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 76>>
    %subview_70 = memref.subview %collapse_shape_53[4] [1] [1] : memref<5xi16, strided<[1], offset: 10>> to memref<1xi16, strided<[1], offset: 14>>
    %collapse_shape_71 = memref.collapse_shape %subview_70 [] : memref<1xi16, strided<[1], offset: 14>> into memref<i16, strided<[], offset: 14>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_69, %collapse_shape_71 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 76>>, memref<i16, strided<[], offset: 14>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_72 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_68, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_72 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_73 = memref.subview %alloc_0[0, 0, 3, 0] [1, 1, 16, 36] [1, 1, 2, 1] : memref<1x1x36x36xi16> to memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 108>>
    %subview_74 = memref.subview %subview_73[0, 0, 0, 0] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 108>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 108>>
    %subview_75 = memref.subview %collapse_shape[3, 0] [1, 5] [1, 1] : memref<5x5xi16> to memref<1x5xi16, strided<[5, 1], offset: 15>>
    %collapse_shape_76 = memref.collapse_shape %subview_75 [[0, 1]] : memref<1x5xi16, strided<[5, 1], offset: 15>> into memref<5xi16, strided<[1], offset: 15>>
    %subview_77 = memref.subview %collapse_shape_76[0] [1] [1] : memref<5xi16, strided<[1], offset: 15>> to memref<1xi16, strided<[1], offset: 15>>
    %collapse_shape_78 = memref.collapse_shape %subview_77 [] : memref<1xi16, strided<[1], offset: 15>> into memref<i16, strided<[], offset: 15>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_74, %collapse_shape_78 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 108>>, memref<i16, strided<[], offset: 15>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_79 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_72, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_79 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_80 = memref.subview %subview_73[0, 0, 0, 1] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 108>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 109>>
    %subview_81 = memref.subview %collapse_shape_76[1] [1] [1] : memref<5xi16, strided<[1], offset: 15>> to memref<1xi16, strided<[1], offset: 16>>
    %collapse_shape_82 = memref.collapse_shape %subview_81 [] : memref<1xi16, strided<[1], offset: 16>> into memref<i16, strided<[], offset: 16>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_80, %collapse_shape_82 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 109>>, memref<i16, strided<[], offset: 16>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_83 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_79, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_83 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_84 = memref.subview %subview_73[0, 0, 0, 2] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 108>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 110>>
    %subview_85 = memref.subview %collapse_shape_76[2] [1] [1] : memref<5xi16, strided<[1], offset: 15>> to memref<1xi16, strided<[1], offset: 17>>
    %collapse_shape_86 = memref.collapse_shape %subview_85 [] : memref<1xi16, strided<[1], offset: 17>> into memref<i16, strided<[], offset: 17>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_84, %collapse_shape_86 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 110>>, memref<i16, strided<[], offset: 17>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_87 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_83, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_87 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_88 = memref.subview %subview_73[0, 0, 0, 3] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 108>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 111>>
    %subview_89 = memref.subview %collapse_shape_76[3] [1] [1] : memref<5xi16, strided<[1], offset: 15>> to memref<1xi16, strided<[1], offset: 18>>
    %collapse_shape_90 = memref.collapse_shape %subview_89 [] : memref<1xi16, strided<[1], offset: 18>> into memref<i16, strided<[], offset: 18>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_88, %collapse_shape_90 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 111>>, memref<i16, strided<[], offset: 18>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_91 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_87, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_91 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_92 = memref.subview %subview_73[0, 0, 0, 4] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 108>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 112>>
    %subview_93 = memref.subview %collapse_shape_76[4] [1] [1] : memref<5xi16, strided<[1], offset: 15>> to memref<1xi16, strided<[1], offset: 19>>
    %collapse_shape_94 = memref.collapse_shape %subview_93 [] : memref<1xi16, strided<[1], offset: 19>> into memref<i16, strided<[], offset: 19>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_92, %collapse_shape_94 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 112>>, memref<i16, strided<[], offset: 19>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_95 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_91, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_95 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_96 = memref.subview %alloc_0[0, 0, 4, 0] [1, 1, 16, 36] [1, 1, 2, 1] : memref<1x1x36x36xi16> to memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 144>>
    %subview_97 = memref.subview %subview_96[0, 0, 0, 0] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 144>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 144>>
    %subview_98 = memref.subview %collapse_shape[4, 0] [1, 5] [1, 1] : memref<5x5xi16> to memref<1x5xi16, strided<[5, 1], offset: 20>>
    %collapse_shape_99 = memref.collapse_shape %subview_98 [[0, 1]] : memref<1x5xi16, strided<[5, 1], offset: 20>> into memref<5xi16, strided<[1], offset: 20>>
    %subview_100 = memref.subview %collapse_shape_99[0] [1] [1] : memref<5xi16, strided<[1], offset: 20>> to memref<1xi16, strided<[1], offset: 20>>
    %collapse_shape_101 = memref.collapse_shape %subview_100 [] : memref<1xi16, strided<[1], offset: 20>> into memref<i16, strided<[], offset: 20>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_97, %collapse_shape_101 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 144>>, memref<i16, strided<[], offset: 20>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_102 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_95, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_102 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_103 = memref.subview %subview_96[0, 0, 0, 1] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 144>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 145>>
    %subview_104 = memref.subview %collapse_shape_99[1] [1] [1] : memref<5xi16, strided<[1], offset: 20>> to memref<1xi16, strided<[1], offset: 21>>
    %collapse_shape_105 = memref.collapse_shape %subview_104 [] : memref<1xi16, strided<[1], offset: 21>> into memref<i16, strided<[], offset: 21>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_103, %collapse_shape_105 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 145>>, memref<i16, strided<[], offset: 21>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_106 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_102, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_106 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_107 = memref.subview %subview_96[0, 0, 0, 2] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 144>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 146>>
    %subview_108 = memref.subview %collapse_shape_99[2] [1] [1] : memref<5xi16, strided<[1], offset: 20>> to memref<1xi16, strided<[1], offset: 22>>
    %collapse_shape_109 = memref.collapse_shape %subview_108 [] : memref<1xi16, strided<[1], offset: 22>> into memref<i16, strided<[], offset: 22>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_107, %collapse_shape_109 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 146>>, memref<i16, strided<[], offset: 22>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_110 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_106, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_110 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_111 = memref.subview %subview_96[0, 0, 0, 3] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 144>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 147>>
    %subview_112 = memref.subview %collapse_shape_99[3] [1] [1] : memref<5xi16, strided<[1], offset: 20>> to memref<1xi16, strided<[1], offset: 23>>
    %collapse_shape_113 = memref.collapse_shape %subview_112 [] : memref<1xi16, strided<[1], offset: 23>> into memref<i16, strided<[], offset: 23>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_111, %collapse_shape_113 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 147>>, memref<i16, strided<[], offset: 23>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    %alloc_114 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_110, %alloc_9 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_114 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %subview_115 = memref.subview %subview_96[0, 0, 0, 4] [1, 1, 16, 16] [1, 1, 1, 2] : memref<1x1x16x36xi16, strided<[1296, 1296, 72, 1], offset: 144>> to memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 148>>
    %subview_116 = memref.subview %collapse_shape_99[4] [1] [1] : memref<5xi16, strided<[1], offset: 20>> to memref<1xi16, strided<[1], offset: 24>>
    %collapse_shape_117 = memref.collapse_shape %subview_116 [] : memref<1xi16, strided<[1], offset: 24>> into memref<i16, strided<[], offset: 24>>
    linalg.generic {indexing_maps = [#map, #map2, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%subview_115, %collapse_shape_117 : memref<1x1x16x16xi16, strided<[1296, 1296, 72, 2], offset: 148>>, memref<i16, strided<[], offset: 24>>) outs(%alloc_8 : memref<1x1x16x16xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    %alloc_118 = memref.alloc() {alignment = 64 : i64} : memref<1x1x16x16xi32>
    linalg.generic {indexing_maps = [#map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_8 : memref<1x1x16x16xi16>) outs(%alloc_118 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      linalg.yield %10 : i32
    }
    linalg.generic {indexing_maps = [#map, #map, #map1], iterator_types = ["parallel", "parallel", "parallel", "parallel"]} ins(%alloc_114, %alloc_118 : memref<1x1x16x16xi32>, memref<1x1x16x16xi32>) outs(%alloc_9 : memref<1x1x16x16xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    %collapse_shape_119 = memref.collapse_shape %alloc_9 [[0], [1, 2, 3]] : memref<1x1x16x16xi32> into memref<1x256xi32>
    %alloc_120 = memref.alloc() {alignment = 64 : i64} : memref<1x256xi32>
    %alloc_121 = memref.alloc() {alignment = 64 : i64} : memref<1x256xi32>
    linalg.generic {indexing_maps = [#map3, #map4, #map5], iterator_types = ["parallel", "parallel"]} ins(%collapse_shape_119, %8 : memref<1x256xi32>, memref<1x1xi32>) outs(%alloc_121 : memref<1x256xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_121 : memref<1x256xi32>) outs(%alloc_120 : memref<1x256xi32>) {
    ^bb0(%in: i32, %out: i32):
      %10 = arith.cmpi sgt, %in, %c0_i32 : i32
      %11 = arith.select %10, %in, %c0_i32 : i32
      linalg.yield %11 : i32
    }
    %alloc_122 = memref.alloc() {alignment = 64 : i64} : memref<1x256xi32>
    linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_120, %7 : memref<1x256xi32>, memref<i32>) outs(%alloc_122 : memref<1x256xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.divsi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_122, %6 : memref<1x256xi32>, memref<i32>) outs(%alloc_120 : memref<1x256xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.cmpi slt, %in, %in_148 : i32
      %11 = arith.select %10, %in, %in_148 : i32
      linalg.yield %11 : i32
    }
    %alloc_123 = memref.alloc() {alignment = 64 : i64} : memref<1x256xi8>
    linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_120 : memref<1x256xi32>) outs(%alloc_123 : memref<1x256xi8>) {
    ^bb0(%in: i32, %out: i8):
      %10 = arith.trunci %in : i32 to i8
      linalg.yield %10 : i8
    }
    %alloc_124 = memref.alloc() {alignment = 64 : i64} : memref<256x8xi16>
    linalg.generic {indexing_maps = [#map5, #map5], iterator_types = ["parallel", "parallel"]} ins(%5 : memref<256x8xi8>) outs(%alloc_124 : memref<256x8xi16>) {
    ^bb0(%in: i8, %out: i16):
      %10 = arith.extsi %in : i8 to i16
      linalg.yield %10 : i16
    }
    %alloc_125 = memref.alloc() {alignment = 64 : i64} : memref<1x256xi16>
    linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_123 : memref<1x256xi8>) outs(%alloc_125 : memref<1x256xi16>) {
    ^bb0(%in: i8, %out: i16):
      %10 = arith.extsi %in : i8 to i16
      linalg.yield %10 : i16
    }
    %expand_shape = memref.expand_shape %alloc_125 [[0], [1, 2]] output_shape [1, 256, 1] : memref<1x256xi16> into memref<1x256x1xi16>
    %expand_shape_126 = memref.expand_shape %alloc_124 [[0, 1], [2]] output_shape [1, 256, 8] : memref<256x8xi16> into memref<1x256x8xi16>
    %alloc_127 = memref.alloc() {alignment = 64 : i64} : memref<1x256x8xi16>
    linalg.generic {indexing_maps = [#map7, #map8, #map9], iterator_types = ["parallel", "parallel", "parallel"]} ins(%expand_shape, %expand_shape_126 : memref<1x256x1xi16>, memref<1x256x8xi16>) outs(%alloc_127 : memref<1x256x8xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    %alloc_128 = memref.alloc() {alignment = 64 : i64} : memref<1x8xi32>
    linalg.fill ins(%c0_i32 : i32) outs(%alloc_128 : memref<1x8xi32>)
    linalg.generic {indexing_maps = [#map9, #map10], iterator_types = ["parallel", "reduction", "parallel"]} ins(%alloc_127 : memref<1x256x8xi16>) outs(%alloc_128 : memref<1x8xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      %11 = arith.addi %10, %out : i32
      linalg.yield %11 : i32
    }
    %alloc_129 = memref.alloc() {alignment = 64 : i64} : memref<1x8xi32>
    linalg.generic {indexing_maps = [#map3, #map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_128, %4 : memref<1x8xi32>, memref<1x8xi32>) outs(%alloc_129 : memref<1x8xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_129 : memref<1x8xi32>) outs(%alloc_128 : memref<1x8xi32>) {
    ^bb0(%in: i32, %out: i32):
      %10 = arith.cmpi sgt, %in, %c0_i32 : i32
      %11 = arith.select %10, %in, %c0_i32 : i32
      linalg.yield %11 : i32
    }
    %alloc_130 = memref.alloc() {alignment = 64 : i64} : memref<1x8xi32>
    linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_128, %7 : memref<1x8xi32>, memref<i32>) outs(%alloc_130 : memref<1x8xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.divsi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_130, %6 : memref<1x8xi32>, memref<i32>) outs(%alloc_128 : memref<1x8xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.cmpi slt, %in, %in_148 : i32
      %11 = arith.select %10, %in, %in_148 : i32
      linalg.yield %11 : i32
    }
    %alloc_131 = memref.alloc() {alignment = 64 : i64} : memref<1x8xi8>
    linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_128 : memref<1x8xi32>) outs(%alloc_131 : memref<1x8xi8>) {
    ^bb0(%in: i32, %out: i8):
      %10 = arith.trunci %in : i32 to i8
      linalg.yield %10 : i8
    }
    %alloc_132 = memref.alloc() {alignment = 64 : i64} : memref<8x4xi16>
    linalg.generic {indexing_maps = [#map5, #map5], iterator_types = ["parallel", "parallel"]} ins(%3 : memref<8x4xi8>) outs(%alloc_132 : memref<8x4xi16>) {
    ^bb0(%in: i8, %out: i16):
      %10 = arith.extsi %in : i8 to i16
      linalg.yield %10 : i16
    }
    %alloc_133 = memref.alloc() {alignment = 64 : i64} : memref<1x8xi16>
    linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_131 : memref<1x8xi8>) outs(%alloc_133 : memref<1x8xi16>) {
    ^bb0(%in: i8, %out: i16):
      %10 = arith.extsi %in : i8 to i16
      linalg.yield %10 : i16
    }
    %expand_shape_134 = memref.expand_shape %alloc_133 [[0], [1, 2]] output_shape [1, 8, 1] : memref<1x8xi16> into memref<1x8x1xi16>
    %expand_shape_135 = memref.expand_shape %alloc_132 [[0, 1], [2]] output_shape [1, 8, 4] : memref<8x4xi16> into memref<1x8x4xi16>
    %alloc_136 = memref.alloc() {alignment = 64 : i64} : memref<1x8x4xi16>
    linalg.generic {indexing_maps = [#map7, #map8, #map9], iterator_types = ["parallel", "parallel", "parallel"]} ins(%expand_shape_134, %expand_shape_135 : memref<1x8x1xi16>, memref<1x8x4xi16>) outs(%alloc_136 : memref<1x8x4xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    %alloc_137 = memref.alloc() {alignment = 64 : i64} : memref<1x4xi32>
    linalg.fill ins(%c0_i32 : i32) outs(%alloc_137 : memref<1x4xi32>)
    linalg.generic {indexing_maps = [#map9, #map10], iterator_types = ["parallel", "reduction", "parallel"]} ins(%alloc_136 : memref<1x8x4xi16>) outs(%alloc_137 : memref<1x4xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      %11 = arith.addi %10, %out : i32
      linalg.yield %11 : i32
    }
    %alloc_138 = memref.alloc() {alignment = 64 : i64} : memref<1x4xi32>
    linalg.generic {indexing_maps = [#map3, #map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_137, %2 : memref<1x4xi32>, memref<1x4xi32>) outs(%alloc_138 : memref<1x4xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_138 : memref<1x4xi32>) outs(%alloc_137 : memref<1x4xi32>) {
    ^bb0(%in: i32, %out: i32):
      %10 = arith.cmpi sgt, %in, %c0_i32 : i32
      %11 = arith.select %10, %in, %c0_i32 : i32
      linalg.yield %11 : i32
    }
    %alloc_139 = memref.alloc() {alignment = 64 : i64} : memref<1x4xi32>
    linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_137, %7 : memref<1x4xi32>, memref<i32>) outs(%alloc_139 : memref<1x4xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.divsi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    linalg.generic {indexing_maps = [#map3, #map6, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_139, %6 : memref<1x4xi32>, memref<i32>) outs(%alloc_137 : memref<1x4xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.cmpi slt, %in, %in_148 : i32
      %11 = arith.select %10, %in, %in_148 : i32
      linalg.yield %11 : i32
    }
    %alloc_140 = memref.alloc() {alignment = 64 : i64} : memref<1x4xi8>
    linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_137 : memref<1x4xi32>) outs(%alloc_140 : memref<1x4xi8>) {
    ^bb0(%in: i32, %out: i8):
      %10 = arith.trunci %in : i32 to i8
      linalg.yield %10 : i8
    }
    %alloc_141 = memref.alloc() {alignment = 64 : i64} : memref<4x2xi16>
    linalg.generic {indexing_maps = [#map5, #map5], iterator_types = ["parallel", "parallel"]} ins(%1 : memref<4x2xi8>) outs(%alloc_141 : memref<4x2xi16>) {
    ^bb0(%in: i8, %out: i16):
      %10 = arith.extsi %in : i8 to i16
      linalg.yield %10 : i16
    }
    %alloc_142 = memref.alloc() {alignment = 64 : i64} : memref<1x4xi16>
    linalg.generic {indexing_maps = [#map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_140 : memref<1x4xi8>) outs(%alloc_142 : memref<1x4xi16>) {
    ^bb0(%in: i8, %out: i16):
      %10 = arith.extsi %in : i8 to i16
      linalg.yield %10 : i16
    }
    %expand_shape_143 = memref.expand_shape %alloc_142 [[0], [1, 2]] output_shape [1, 4, 1] : memref<1x4xi16> into memref<1x4x1xi16>
    %expand_shape_144 = memref.expand_shape %alloc_141 [[0, 1], [2]] output_shape [1, 4, 2] : memref<4x2xi16> into memref<1x4x2xi16>
    %alloc_145 = memref.alloc() {alignment = 64 : i64} : memref<1x4x2xi16>
    linalg.generic {indexing_maps = [#map7, #map8, #map9], iterator_types = ["parallel", "parallel", "parallel"]} ins(%expand_shape_143, %expand_shape_144 : memref<1x4x1xi16>, memref<1x4x2xi16>) outs(%alloc_145 : memref<1x4x2xi16>) {
    ^bb0(%in: i16, %in_148: i16, %out: i16):
      %10 = arith.muli %in, %in_148 : i16
      linalg.yield %10 : i16
    }
    %alloc_146 = memref.alloc() {alignment = 64 : i64} : memref<1x2xi32>
    %alloc_147 = memref.alloc() {alignment = 64 : i64} : memref<1x2xi32>
    linalg.fill ins(%c0_i32 : i32) outs(%alloc_147 : memref<1x2xi32>)
    linalg.generic {indexing_maps = [#map9, #map10], iterator_types = ["parallel", "reduction", "parallel"]} ins(%alloc_145 : memref<1x4x2xi16>) outs(%alloc_147 : memref<1x2xi32>) {
    ^bb0(%in: i16, %out: i32):
      %10 = arith.extsi %in : i16 to i32
      %11 = arith.addi %10, %out : i32
      linalg.yield %11 : i32
    }
    linalg.generic {indexing_maps = [#map3, #map3, #map5], iterator_types = ["parallel", "parallel"]} ins(%alloc_147, %0 : memref<1x2xi32>, memref<1x2xi32>) outs(%alloc_146 : memref<1x2xi32>) {
    ^bb0(%in: i32, %in_148: i32, %out: i32):
      %10 = arith.addi %in, %in_148 : i32
      linalg.yield %10 : i32
    }
    memref.copy %alloc_146, %arg1 : memref<1x2xi32> to memref<1x2xi32>
    soda.terminator
    }
    return
  }
}

