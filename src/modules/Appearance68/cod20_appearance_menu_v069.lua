-- Private MW feedback dependency; loaded only by the main entry.

-- Private factory keeps its settings owner; the main entry controls its lifecycle.
local Assets={glyphs={
["mods/codex/cod20_label_v055/g0190991e98c3ddf27d10"]={"mods/codex/cod20_appearance_v069/g1",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g02475fd00900c9f0f554"]={"mods/codex/cod20_appearance_v069/g2",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g02923664949274ca4402"]={"mods/codex/cod20_appearance_v069/g3",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g030a110dac8a6670dfe5"]={"mods/codex/cod20_appearance_v069/g4",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g036ba52fb581d4438b82"]={"mods/codex/cod20_appearance_v069/g5",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g040d5a2ea3f6728a382d"]={"mods/codex/cod20_appearance_v069/g6",0.2500000000,0.2916666667,1.5000000000,1.5833333333},
["mods/codex/cod20_label_v055/g05ec7935c16bf1b65810"]={"mods/codex/cod20_appearance_v069/g7",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g07c1d1f99ac1c15fa5bb"]={"mods/codex/cod20_appearance_v069/g8",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g09dad46958d748cfb4a6"]={"mods/codex/cod20_appearance_v069/g9",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g0ad00bf8e5c8b4826d95"]={"mods/codex/cod20_appearance_v069/g10",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g0baa2beb3e302ae289c3"]={"mods/codex/cod20_appearance_v069/g11",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g0c0f916d680a761f93e5"]={"mods/codex/cod20_appearance_v069/g12",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g0c6273c328115624411f"]={"mods/codex/cod20_appearance_v069/g13",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g0d8948d404f3931c14d6"]={"mods/codex/cod20_appearance_v069/g14",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g0e85e6349a7df3e48778"]={"mods/codex/cod20_appearance_v069/g15",0.2500000000,0.2916666667,1.5000000000,1.5833333333},
["mods/codex/cod20_label_v055/g0f2d6192173587859d7d"]={"mods/codex/cod20_appearance_v069/g16",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g10469c6d7a1182bcf518"]={"mods/codex/cod20_appearance_v069/g17",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g10c94a65fcca006c6efe"]={"mods/codex/cod20_appearance_v069/g18",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g11ffd9c5f31835c60aad"]={"mods/codex/cod20_appearance_v069/g19",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g127f469f4c9d51220de3"]={"mods/codex/cod20_appearance_v069/g20",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g13e1b06d3dea02a86c77"]={"mods/codex/cod20_appearance_v069/g21",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g149cc0027585ba9ec960"]={"mods/codex/cod20_appearance_v069/g22",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g17a9a2bbfe5e00ee27da"]={"mods/codex/cod20_appearance_v069/g23",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g19747bc6091677c850f1"]={"mods/codex/cod20_appearance_v069/g24",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g1adc03c3b9746f0e7bd7"]={"mods/codex/cod20_appearance_v069/g25",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g1c4e1755ab5a3114f584"]={"mods/codex/cod20_appearance_v069/g26",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g1dbaac56aad5fc70dbc0"]={"mods/codex/cod20_appearance_v069/g27",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g1fd9c837b0d30fe8820f"]={"mods/codex/cod20_appearance_v069/g28",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g201c94c9c1e9d0b12db3"]={"mods/codex/cod20_appearance_v069/g29",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g24e45d937de2da17c87a"]={"mods/codex/cod20_appearance_v069/g30",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g24ecb43f71c5f0133069"]={"mods/codex/cod20_appearance_v069/g31",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g263d8b2545a55ed35314"]={"mods/codex/cod20_appearance_v069/g32",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g26b609257c0a796fcc3a"]={"mods/codex/cod20_appearance_v069/g33",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g26e365911dd4da8eb11c"]={"mods/codex/cod20_appearance_v069/g34",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g2a8e6c07f51a8057bae5"]={"mods/codex/cod20_appearance_v069/g35",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g2c4c9193b7d58644e56b"]={"mods/codex/cod20_appearance_v069/g36",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g2d82205f25104b83d74d"]={"mods/codex/cod20_appearance_v069/g37",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g2d8d5ab10e4fb7d3d6a9"]={"mods/codex/cod20_appearance_v069/g38",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g2e6f73c359f6e4a62542"]={"mods/codex/cod20_appearance_v069/g39",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g2f55e0a68fb6703c814e"]={"mods/codex/cod20_appearance_v069/g40",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g327388860eca3fe19a07"]={"mods/codex/cod20_appearance_v069/g41",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g32820695c4efdd49ef86"]={"mods/codex/cod20_appearance_v069/g42",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g333c3602610c8aacd9f5"]={"mods/codex/cod20_appearance_v069/g43",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g340b10669d13471379cd"]={"mods/codex/cod20_appearance_v069/g44",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g3585369f20b4a93b0b8e"]={"mods/codex/cod20_appearance_v069/g45",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g3a70a7731c7c786dadce"]={"mods/codex/cod20_appearance_v069/g46",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g3ac3c40c41b122758077"]={"mods/codex/cod20_appearance_v069/g47",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g3fb213472beae1a79ea7"]={"mods/codex/cod20_appearance_v069/g48",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g41db90dc491afad23443"]={"mods/codex/cod20_appearance_v069/g49",0.3500000000,0.2916666667,1.7000000000,1.5833333333},
["mods/codex/cod20_label_v055/g4385de866c10d01d6942"]={"mods/codex/cod20_appearance_v069/g50",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g448088f714ffdbd41621"]={"mods/codex/cod20_appearance_v069/g51",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g45461d223e995a95bce4"]={"mods/codex/cod20_appearance_v069/g52",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g4c2b6f139345f78d11d8"]={"mods/codex/cod20_appearance_v069/g53",0.2500000000,0.2916666667,1.5000000000,1.5833333333},
["mods/codex/cod20_label_v055/g4d083d78e2869e0f3d55"]={"mods/codex/cod20_appearance_v069/g54",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g4eff4ac9892bb540d082"]={"mods/codex/cod20_appearance_v069/g55",0.2916666667,0.2500000000,1.5833333333,1.5000000000},
["mods/codex/cod20_label_v055/g4f3f8c1285113d1fb621"]={"mods/codex/cod20_appearance_v069/g56",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g50e9193662b933aefc6c"]={"mods/codex/cod20_appearance_v069/g57",0.3500000000,0.3500000000,1.7000000000,1.7000000000},
["mods/codex/cod20_label_v055/g5340cd2585b778742706"]={"mods/codex/cod20_appearance_v069/g58",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g534ca80764ccc3df8cf2"]={"mods/codex/cod20_appearance_v069/g59",0.2500000000,0.2916666667,1.5000000000,1.5833333333},
["mods/codex/cod20_label_v055/g55242713f7f4baa5d127"]={"mods/codex/cod20_appearance_v069/g60",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g568be601577e3b6a3316"]={"mods/codex/cod20_appearance_v069/g61",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g57148a2eb882f3e9e37e"]={"mods/codex/cod20_appearance_v069/g62",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g572888437d991f48fff1"]={"mods/codex/cod20_appearance_v069/g63",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g5824f02b296c681346f3"]={"mods/codex/cod20_appearance_v069/g64",0.3500000000,0.2916666667,1.7000000000,1.5833333333},
["mods/codex/cod20_label_v055/g5c22643f47fa7b66dece"]={"mods/codex/cod20_appearance_v069/g65",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g5e7b1e7ace78e5aa13c1"]={"mods/codex/cod20_appearance_v069/g66",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g5ec1c57eb84aa815e1b2"]={"mods/codex/cod20_appearance_v069/g67",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g6174272519f263febfa9"]={"mods/codex/cod20_appearance_v069/g68",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g694825d5830ac8647b55"]={"mods/codex/cod20_appearance_v069/g69",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g69ab1544868e9eb47eaf"]={"mods/codex/cod20_appearance_v069/g70",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g6b2f96e55dd80b1c77f6"]={"mods/codex/cod20_appearance_v069/g71",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g6f76e7b6a6c5a13ce4c3"]={"mods/codex/cod20_appearance_v069/g72",0.2500000000,0.5833333333,1.5000000000,2.1666666667},
["mods/codex/cod20_label_v055/g7158886894f9095e8bcd"]={"mods/codex/cod20_appearance_v069/g73",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g71607c400b8565a2545c"]={"mods/codex/cod20_appearance_v069/g74",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g71775e1f7a6dcb43944d"]={"mods/codex/cod20_appearance_v069/g75",0.3500000000,0.2916666667,1.7000000000,1.5833333333},
["mods/codex/cod20_label_v055/g72444036493b71d2c89b"]={"mods/codex/cod20_appearance_v069/g76",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g72af05651c3af67b1b31"]={"mods/codex/cod20_appearance_v069/g77",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g746f063f43f41bd7415b"]={"mods/codex/cod20_appearance_v069/g78",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g75333fe1c1376d98d38a"]={"mods/codex/cod20_appearance_v069/g79",0.5833333333,0.2916666667,2.1666666667,1.5833333333},
["mods/codex/cod20_label_v055/g7591d050eb3ddad5a75f"]={"mods/codex/cod20_appearance_v069/g80",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g75dc6b1eaae61e4f0e5d"]={"mods/codex/cod20_appearance_v069/g81",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g7860c948e016d8c5086d"]={"mods/codex/cod20_appearance_v069/g82",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g79aae23719a4e4ed01e7"]={"mods/codex/cod20_appearance_v069/g83",0.4375000000,0.2916666667,1.8750000000,1.5833333333},
["mods/codex/cod20_label_v055/g7a9e8f211b2f82bb4e32"]={"mods/codex/cod20_appearance_v069/g84",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g7b2fdc55b5fe6489d22b"]={"mods/codex/cod20_appearance_v069/g85",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g7b6bc048263aa20aa87f"]={"mods/codex/cod20_appearance_v069/g86",0.3500000000,0.2916666667,1.7000000000,1.5833333333},
["mods/codex/cod20_label_v055/g7d25b0ec5c698ca6f9a8"]={"mods/codex/cod20_appearance_v069/g87",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g7d2a8a3e1b0c4c5c6cde"]={"mods/codex/cod20_appearance_v069/g88",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g7daee91df677778e6278"]={"mods/codex/cod20_appearance_v069/g89",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g817a12375951d5949a4b"]={"mods/codex/cod20_appearance_v069/g90",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g82e92a2c3efdb3b6c2f5"]={"mods/codex/cod20_appearance_v069/g91",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g847dbd0280c2e25e3202"]={"mods/codex/cod20_appearance_v069/g92",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g85777193faaac3cfe6c7"]={"mods/codex/cod20_appearance_v069/g93",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g85a3082ceffc5df8b4e5"]={"mods/codex/cod20_appearance_v069/g94",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g86c5647acde0c90c38bb"]={"mods/codex/cod20_appearance_v069/g95",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g87109a58d727959fccea"]={"mods/codex/cod20_appearance_v069/g96",0.5833333333,0.4375000000,2.1666666667,1.8750000000},
["mods/codex/cod20_label_v055/g8bb002f8e120ba95861b"]={"mods/codex/cod20_appearance_v069/g97",0.5833333333,0.2916666667,2.1666666667,1.5833333333},
["mods/codex/cod20_label_v055/g8ebb2a2b0bf9481f63eb"]={"mods/codex/cod20_appearance_v069/g98",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g9027306539d3ddb6f363"]={"mods/codex/cod20_appearance_v069/g99",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g908ecb04e69de2fd4dc2"]={"mods/codex/cod20_appearance_v069/g100",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g92eb010407c1ba75d3ed"]={"mods/codex/cod20_appearance_v069/g101",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g93375a5a91dfab5ac76c"]={"mods/codex/cod20_appearance_v069/g102",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g935c3b24dcce31da544e"]={"mods/codex/cod20_appearance_v069/g103",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g937c4680a8829ed369b9"]={"mods/codex/cod20_appearance_v069/g104",0.5833333333,0.2916666667,2.1666666667,1.5833333333},
["mods/codex/cod20_label_v055/g93ee9970a2b1ca8cb0e8"]={"mods/codex/cod20_appearance_v069/g105",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/g9849a13d2e1374a40bb3"]={"mods/codex/cod20_appearance_v069/g106",0.2916666667,0.2500000000,1.5833333333,1.5000000000},
["mods/codex/cod20_label_v055/g9dc76d2a72b31378ffda"]={"mods/codex/cod20_appearance_v069/g107",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/g9f790b714e0efe6cccd2"]={"mods/codex/cod20_appearance_v069/g108",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/ga14090aef61c02278f8c"]={"mods/codex/cod20_appearance_v069/g109",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/ga3d42aaf9a1869c70bad"]={"mods/codex/cod20_appearance_v069/g110",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/ga48369d763290bc6cefe"]={"mods/codex/cod20_appearance_v069/g111",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/ga4da7535a035e109ceca"]={"mods/codex/cod20_appearance_v069/g112",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/ga5955d2081017729c57a"]={"mods/codex/cod20_appearance_v069/g113",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gab8e85fcdeb8ba57b8aa"]={"mods/codex/cod20_appearance_v069/g114",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gabe274b03bfadaacbeb7"]={"mods/codex/cod20_appearance_v069/g115",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/gac6d27452fe0ab91edcb"]={"mods/codex/cod20_appearance_v069/g116",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gad6902ce5e2174307732"]={"mods/codex/cod20_appearance_v069/g117",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gb037da5b342d4c9f5e38"]={"mods/codex/cod20_appearance_v069/g118",0.2500000000,0.2916666667,1.5000000000,1.5833333333},
["mods/codex/cod20_label_v055/gb203bc20e1c470ccf892"]={"mods/codex/cod20_appearance_v069/g119",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gb4b55023eb27a4e636ca"]={"mods/codex/cod20_appearance_v069/g120",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gb4ec267721d0dbdead14"]={"mods/codex/cod20_appearance_v069/g121",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gb531c63a7896379dc12a"]={"mods/codex/cod20_appearance_v069/g122",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gb8149a898ffffae79b23"]={"mods/codex/cod20_appearance_v069/g123",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gba5a8e113d2608b787a4"]={"mods/codex/cod20_appearance_v069/g124",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gbbe6aa2eb8eb1f9eac28"]={"mods/codex/cod20_appearance_v069/g125",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gbc7a3a8efda9ab48b2d5"]={"mods/codex/cod20_appearance_v069/g126",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gbf10f063b19146801767"]={"mods/codex/cod20_appearance_v069/g127",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gbf1f7a6d086582527c52"]={"mods/codex/cod20_appearance_v069/g128",0.5833333333,0.5833333333,2.1666666667,2.1666666667},
["mods/codex/cod20_label_v055/gbf37e55279158bff0e33"]={"mods/codex/cod20_appearance_v069/g129",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/gc1c1dbc4d3f907558166"]={"mods/codex/cod20_appearance_v069/g130",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gc3463476110e278801c4"]={"mods/codex/cod20_appearance_v069/g131",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/gc51a3a0894a5b5edfd0a"]={"mods/codex/cod20_appearance_v069/g132",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/gc5c52951997e67c80000"]={"mods/codex/cod20_appearance_v069/g133",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gcc4d5808e571f4008d31"]={"mods/codex/cod20_appearance_v069/g134",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gcc83177dc30bfd6178e8"]={"mods/codex/cod20_appearance_v069/g135",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gccf591a754ae458c07b1"]={"mods/codex/cod20_appearance_v069/g136",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/gcda0f35b83ca91143cee"]={"mods/codex/cod20_appearance_v069/g137",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gce117936dfc95831d620"]={"mods/codex/cod20_appearance_v069/g138",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gce3c8c8599739f5fbb07"]={"mods/codex/cod20_appearance_v069/g139",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gcf820e8ff66e6f0d267a"]={"mods/codex/cod20_appearance_v069/g140",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gd070856fb001f9486dfc"]={"mods/codex/cod20_appearance_v069/g141",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gd0fd58906aa99f599f94"]={"mods/codex/cod20_appearance_v069/g142",0.4375000000,0.5833333333,1.8750000000,2.1666666667},
["mods/codex/cod20_label_v055/gd20f8a6aaf9acb4b4a1f"]={"mods/codex/cod20_appearance_v069/g143",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gd2371429c753d1d07cbd"]={"mods/codex/cod20_appearance_v069/g144",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gd34a07623c080f3fc55e"]={"mods/codex/cod20_appearance_v069/g145",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gd42b17667942f07008e1"]={"mods/codex/cod20_appearance_v069/g146",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gd44d3c726682a64a5437"]={"mods/codex/cod20_appearance_v069/g147",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gd70546a5bcf07d72ff93"]={"mods/codex/cod20_appearance_v069/g148",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gd810829938cae2f7290d"]={"mods/codex/cod20_appearance_v069/g149",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gd90789fd0f72b33b2ab3"]={"mods/codex/cod20_appearance_v069/g150",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gdcfa38679e74dedaed2c"]={"mods/codex/cod20_appearance_v069/g151",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gdd7678bf49e3a9569499"]={"mods/codex/cod20_appearance_v069/g152",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/ge3b5f15c5589d17d71ab"]={"mods/codex/cod20_appearance_v069/g153",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/ge4aca295f046c8c7a00c"]={"mods/codex/cod20_appearance_v069/g154",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/ge85e045b20ea7f90a00b"]={"mods/codex/cod20_appearance_v069/g155",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/ge8fa859a2bf8541d1c2b"]={"mods/codex/cod20_appearance_v069/g156",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/ge9061d5dd3d61748ade0"]={"mods/codex/cod20_appearance_v069/g157",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/ge95d9d9ccb848fd57827"]={"mods/codex/cod20_appearance_v069/g158",0.2916666667,0.2916666667,1.5833333333,1.5833333333},
["mods/codex/cod20_label_v055/gea48a2efa58207433ef8"]={"mods/codex/cod20_appearance_v069/g159",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gec43a0a21ee799b0e532"]={"mods/codex/cod20_appearance_v069/g160",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gf054eafacbd941076baf"]={"mods/codex/cod20_appearance_v069/g161",0.3500000000,0.2916666667,1.7000000000,1.5833333333},
["mods/codex/cod20_label_v055/gf42e7920f774603924e9"]={"mods/codex/cod20_appearance_v069/g162",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gf716ec32d928bf41eafb"]={"mods/codex/cod20_appearance_v069/g163",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gfc870d426ba98ae8861a"]={"mods/codex/cod20_appearance_v069/g164",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gfce2883c9ac2643aaa52"]={"mods/codex/cod20_appearance_v069/g165",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gfde1c5104fa76eb727d1"]={"mods/codex/cod20_appearance_v069/g166",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_label_v055/gff686978d124ac56f346"]={"mods/codex/cod20_appearance_v069/g167",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_xp_v057/classic_labels_03182c94f1428867"]={"mods/codex/cod20_appearance_v069/g168",0.0486111111,0.3684210526,1.0972222222,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_06659319dce5b93c"]={"mods/codex/cod20_appearance_v069/g169",0.0648148148,0.3684210526,1.1296296296,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_11128d8abfc8af09"]={"mods/codex/cod20_appearance_v069/g170",0.0346534653,0.3684210526,1.0693069307,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_12c6071f90cdb892"]={"mods/codex/cod20_appearance_v069/g171",0.0429447853,0.3684210526,1.0858895706,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_164cfe33001d0e53"]={"mods/codex/cod20_appearance_v069/g172",0.0374331551,0.3684210526,1.0748663102,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_22ea7531b78db2dd"]={"mods/codex/cod20_appearance_v069/g173",0.0311111111,0.3684210526,1.0622222222,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_28877ed2e94bcd3b"]={"mods/codex/cod20_appearance_v069/g174",0.0551181102,0.3684210526,1.1102362205,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_2a20aa1ecb4e39aa"]={"mods/codex/cod20_appearance_v069/g175",0.0295358650,0.3684210526,1.0590717300,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_2dcd64f4d041abb8"]={"mods/codex/cod20_appearance_v069/g176",0.0355329949,0.3684210526,1.0710659898,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_3c813e95cd0954c4"]={"mods/codex/cod20_appearance_v069/g177",0.0395480226,0.3684210526,1.0790960452,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_4afb4a40eeb0973a"]={"mods/codex/cod20_appearance_v069/g178",0.0239726027,0.3684210526,1.0479452055,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_50174ed81b919076"]={"mods/codex/cod20_appearance_v069/g179",0.0752688172,0.3684210526,1.1505376344,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_51f9a5c5cc98d329"]={"mods/codex/cod20_appearance_v069/g180",0.0445859873,0.3684210526,1.0891719745,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_524c33185095adb9"]={"mods/codex/cod20_appearance_v069/g181",0.0358974359,0.3684210526,1.0717948718,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_57479ac57a952799"]={"mods/codex/cod20_appearance_v069/g182",0.0351758794,0.3684210526,1.0703517588,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_5ed0211ab2527b5e"]={"mods/codex/cod20_appearance_v069/g183",0.0496453901,0.3333333333,1.0992907801,1.6666666667},
["mods/codex/cod20_xp_v057/classic_labels_6075e2f903ff62b7"]={"mods/codex/cod20_appearance_v069/g184",0.0546875000,0.3684210526,1.1093750000,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_6c5f66dc0c3dda5f"]={"mods/codex/cod20_appearance_v069/g185",0.0380434783,0.3684210526,1.0760869565,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_769817202f01df1e"]={"mods/codex/cod20_appearance_v069/g186",0.0270270270,0.3684210526,1.0540540541,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_8296eb85bf605eef"]={"mods/codex/cod20_appearance_v069/g187",0.0414201183,0.3684210526,1.0828402367,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_83f265e906fb0f91"]={"mods/codex/cod20_appearance_v069/g188",0.0355329949,0.3684210526,1.0710659898,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_887911b4d5367039"]={"mods/codex/cod20_appearance_v069/g189",0.0476190476,0.3684210526,1.0952380952,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_8a4ec565499ec240"]={"mods/codex/cod20_appearance_v069/g190",0.0518518519,0.3684210526,1.1037037037,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_8a63e293a931cbde"]={"mods/codex/cod20_appearance_v069/g191",0.0419161677,0.3684210526,1.0838323353,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_8f6cb7bfae9a4392"]={"mods/codex/cod20_appearance_v069/g192",0.0167064439,0.3684210526,1.0334128878,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_92eadb17920bae8a"]={"mods/codex/cod20_appearance_v069/g193",0.0402298851,0.3684210526,1.0804597701,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_bdc2e1b506ec81bf"]={"mods/codex/cod20_appearance_v069/g194",0.0351758794,0.3684210526,1.0703517588,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_c902f45adc2ca31b"]={"mods/codex/cod20_appearance_v069/g195",0.0209580838,0.3684210526,1.0419161677,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_e631f1a66b9136df"]={"mods/codex/cod20_appearance_v069/g196",0.0578512397,0.3684210526,1.1157024793,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_f31bdc993781e495"]={"mods/codex/cod20_appearance_v069/g197",0.0482758621,0.3684210526,1.0965517241,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_f3f00eea32f41c0b"]={"mods/codex/cod20_appearance_v069/g198",0.0445859873,0.3684210526,1.0891719745,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_f5fb5fec3d57152d"]={"mods/codex/cod20_appearance_v069/g199",0.0486111111,0.3684210526,1.0972222222,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_fabd22acc6de5e91"]={"mods/codex/cod20_appearance_v069/g200",0.0242214533,0.3684210526,1.0484429066,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_fb9a8c18f8122a2d"]={"mods/codex/cod20_appearance_v069/g201",0.0598290598,0.3684210526,1.1196581197,1.7368421053},
["mods/codex/cod20_xp_v057/classic_labels_ff268fb278bee8d0"]={"mods/codex/cod20_appearance_v069/g202",0.0619469027,0.3684210526,1.1238938053,1.7368421053},
["mods/codex/cod20_xp_v057/classic_xp_19581e27de7ced00"]={"mods/codex/cod20_appearance_v069/g203",0.4117647059,0.2800000000,1.8235294118,1.5600000000},
["mods/codex/cod20_xp_v057/classic_xp_2c624232cdd22177"]={"mods/codex/cod20_appearance_v069/g204",0.4117647059,0.2800000000,1.8235294118,1.5600000000},
["mods/codex/cod20_xp_v057/classic_xp_4b227777d4dd1fc6"]={"mods/codex/cod20_appearance_v069/g205",0.3684210526,0.2800000000,1.7368421053,1.5600000000},
["mods/codex/cod20_xp_v057/classic_xp_4b68ab3847feda7d"]={"mods/codex/cod20_appearance_v069/g206",0.3043478261,0.2800000000,1.6086956522,1.5600000000},
["mods/codex/cod20_xp_v057/classic_xp_4e07408562bedb8b"]={"mods/codex/cod20_appearance_v069/g207",0.4117647059,0.2800000000,1.8235294118,1.5600000000},
["mods/codex/cod20_xp_v057/classic_xp_5c62e091b8c0565f"]={"mods/codex/cod20_appearance_v069/g208",0.3500000000,0.2800000000,1.7000000000,1.5600000000},
["mods/codex/cod20_xp_v057/classic_xp_5feceb66ffc86f38"]={"mods/codex/cod20_appearance_v069/g209",0.4117647059,0.2800000000,1.8235294118,1.5600000000},
["mods/codex/cod20_xp_v057/classic_xp_6b86b273ff34fce1"]={"mods/codex/cod20_appearance_v069/g210",0.5833333333,0.2800000000,2.1666666667,1.5600000000},
["mods/codex/cod20_xp_v057/classic_xp_7902699be42c8a8e"]={"mods/codex/cod20_appearance_v069/g211",0.4117647059,0.2800000000,1.8235294118,1.5600000000},
["mods/codex/cod20_xp_v057/classic_xp_a318c24216defe20"]={"mods/codex/cod20_appearance_v069/g212",0.3888888889,0.3888888889,1.7777777778,1.7777777778},
["mods/codex/cod20_xp_v057/classic_xp_d4735e3a265e16ee"]={"mods/codex/cod20_appearance_v069/g213",0.4117647059,0.2800000000,1.8235294118,1.5600000000},
["mods/codex/cod20_xp_v057/classic_xp_e7f6c011776e8db7"]={"mods/codex/cod20_appearance_v069/g214",0.3888888889,0.2800000000,1.7777777778,1.5600000000},
["mods/codex/cod20_xp_v057/classic_xp_ef2d127de37b942b"]={"mods/codex/cod20_appearance_v069/g215",0.3888888889,0.2800000000,1.7777777778,1.5600000000},
["mods/codex/cod20_xp_v057/classic_zh_labels_03374670612bf186"]={"mods/codex/cod20_appearance_v069/g216",0.1186440678,0.2333333333,1.2372881356,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_042cafed9ca73c43"]={"mods/codex/cod20_appearance_v069/g217",0.0593220339,0.2258064516,1.1186440678,1.4516129032},
["mods/codex/cod20_xp_v057/classic_zh_labels_0c37f2df707544ab"]={"mods/codex/cod20_appearance_v069/g218",0.0530303030,0.2333333333,1.1060606061,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_117ecdd2b740c37b"]={"mods/codex/cod20_appearance_v069/g219",0.1228070175,0.2413793103,1.2456140351,1.4827586207},
["mods/codex/cod20_xp_v057/classic_zh_labels_13db56a019048511"]={"mods/codex/cod20_appearance_v069/g220",0.0393258427,0.2333333333,1.0786516854,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_21fa407fbe03a786"]={"mods/codex/cod20_appearance_v069/g221",0.0217391304,0.2258064516,1.0434782609,1.4516129032},
["mods/codex/cod20_xp_v057/classic_zh_labels_23a02dada7a30b4d"]={"mods/codex/cod20_appearance_v069/g222",0.0360824742,0.2413793103,1.0721649485,1.4827586207},
["mods/codex/cod20_xp_v057/classic_zh_labels_24c53580a8d8c179"]={"mods/codex/cod20_appearance_v069/g223",0.0393258427,0.2333333333,1.0786516854,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_2baf1e1195aaa469"]={"mods/codex/cod20_appearance_v069/g224",0.1166666667,0.2500000000,1.2333333333,1.5000000000},
["mods/codex/cod20_xp_v057/classic_zh_labels_2e61e02fae5d9f3e"]={"mods/codex/cod20_appearance_v069/g225",0.0395480226,0.2333333333,1.0790960452,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_2f3a36d0e2448ee9"]={"mods/codex/cod20_appearance_v069/g226",0.1186440678,0.2413793103,1.2372881356,1.4827586207},
["mods/codex/cod20_xp_v057/classic_zh_labels_311918211f01f152"]={"mods/codex/cod20_appearance_v069/g227",0.0391061453,0.2333333333,1.0782122905,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_324225eef1d76994"]={"mods/codex/cod20_appearance_v069/g228",0.0593220339,0.2333333333,1.1186440678,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_3455f267e07be26f"]={"mods/codex/cod20_appearance_v069/g229",0.0795454545,0.2258064516,1.1590909091,1.4516129032},
["mods/codex/cod20_xp_v057/classic_zh_labels_3744296a800b7410"]={"mods/codex/cod20_appearance_v069/g230",0.0526315789,0.2333333333,1.1052631579,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_395e0df2a92001d7"]={"mods/codex/cod20_appearance_v069/g231",0.0395480226,0.2333333333,1.0790960452,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_3b5eb5a6455801f5"]={"mods/codex/cod20_appearance_v069/g232",0.1206896552,0.2413793103,1.2413793103,1.4827586207},
["mods/codex/cod20_xp_v057/classic_zh_labels_3bd2fd4372f29a5a"]={"mods/codex/cod20_appearance_v069/g233",0.1186440678,0.2413793103,1.2372881356,1.4827586207},
["mods/codex/cod20_xp_v057/classic_zh_labels_3d38041d1f07f13f"]={"mods/codex/cod20_appearance_v069/g234",0.0393258427,0.2333333333,1.0786516854,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_407e84b8702345db"]={"mods/codex/cod20_appearance_v069/g235",0.0598290598,0.2187500000,1.1196581197,1.4375000000},
["mods/codex/cod20_xp_v057/classic_zh_labels_430995a54eacf167"]={"mods/codex/cod20_appearance_v069/g236",0.0795454545,0.2333333333,1.1590909091,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_511d47a9a1f31ad0"]={"mods/codex/cod20_appearance_v069/g237",0.0603448276,0.2413793103,1.1206896552,1.4827586207},
["mods/codex/cod20_xp_v057/classic_zh_labels_548536c111e3bcf4"]={"mods/codex/cod20_appearance_v069/g238",0.1166666667,0.2413793103,1.2333333333,1.4827586207},
["mods/codex/cod20_xp_v057/classic_zh_labels_5d4b536f91ee2386"]={"mods/codex/cod20_appearance_v069/g239",0.0395480226,0.2333333333,1.0790960452,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_626f720fb010d7e9"]={"mods/codex/cod20_appearance_v069/g240",0.0542635659,0.2333333333,1.1085271318,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_65280d3ae0f4a062"]={"mods/codex/cod20_appearance_v069/g241",0.0434782609,0.2333333333,1.0869565217,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_66f68e3f762939d0"]={"mods/codex/cod20_appearance_v069/g242",0.1186440678,0.2413793103,1.2372881356,1.4827586207},
["mods/codex/cod20_xp_v057/classic_zh_labels_6822ff81f64f1263"]={"mods/codex/cod20_appearance_v069/g243",0.0393258427,0.2333333333,1.0786516854,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_69ae2c131901281a"]={"mods/codex/cod20_appearance_v069/g244",0.0526315789,0.2333333333,1.1052631579,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_6aecbab550e9f61a"]={"mods/codex/cod20_appearance_v069/g245",0.1206896552,0.2333333333,1.2413793103,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_6dc1de14db7a8a43"]={"mods/codex/cod20_appearance_v069/g246",0.0395480226,0.2333333333,1.0790960452,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_6de549d922bb5829"]={"mods/codex/cod20_appearance_v069/g247",0.0795454545,0.2333333333,1.1590909091,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_75cc373a5642c684"]={"mods/codex/cod20_appearance_v069/g248",0.1206896552,0.2333333333,1.2413793103,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_7627216f2a3c8877"]={"mods/codex/cod20_appearance_v069/g249",0.1186440678,0.2333333333,1.2372881356,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_76bf4e5cf5993107"]={"mods/codex/cod20_appearance_v069/g250",0.0395480226,0.2333333333,1.0790960452,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_79ab200339a1f8ca"]={"mods/codex/cod20_appearance_v069/g251",0.1250000000,0.2333333333,1.2500000000,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_7c86b308106529cf"]={"mods/codex/cod20_appearance_v069/g252",0.0437500000,0.2333333333,1.0875000000,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_852d40eb7219d2a7"]={"mods/codex/cod20_appearance_v069/g253",0.0388888889,0.2333333333,1.0777777778,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_87632bb48f025c00"]={"mods/codex/cod20_appearance_v069/g254",0.0593220339,0.2333333333,1.1186440678,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_8e503a3e93714e57"]={"mods/codex/cod20_appearance_v069/g255",0.0804597701,0.2333333333,1.1609195402,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_901e53e377193fa7"]={"mods/codex/cod20_appearance_v069/g256",0.0393258427,0.2333333333,1.0786516854,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_94a2f71adb682dd3"]={"mods/codex/cod20_appearance_v069/g257",0.0393258427,0.2333333333,1.0786516854,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_97b947f90654a330"]={"mods/codex/cod20_appearance_v069/g258",0.0593220339,0.2187500000,1.1186440678,1.4375000000},
["mods/codex/cod20_xp_v057/classic_zh_labels_99704fb2fcc888c7"]={"mods/codex/cod20_appearance_v069/g259",0.0619469027,0.2333333333,1.1238938053,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_9c8e519a14e16e23"]={"mods/codex/cod20_appearance_v069/g260",0.0395480226,0.2333333333,1.0790960452,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_a2f59df1dee98922"]={"mods/codex/cod20_appearance_v069/g261",0.0795454545,0.2333333333,1.1590909091,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_a342ae9a25c80b57"]={"mods/codex/cod20_appearance_v069/g262",0.0530303030,0.2333333333,1.1060606061,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_a7098e137c916e30"]={"mods/codex/cod20_appearance_v069/g263",0.1186440678,0.2500000000,1.2372881356,1.5000000000},
["mods/codex/cod20_xp_v057/classic_zh_labels_a83f8873bdb5ff6c"]={"mods/codex/cod20_appearance_v069/g264",0.0393258427,0.2333333333,1.0786516854,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_ae0ee6a083cc1804"]={"mods/codex/cod20_appearance_v069/g265",0.0603448276,0.2333333333,1.1206896552,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_afb79437aeedc227"]={"mods/codex/cod20_appearance_v069/g266",0.0518518519,0.2333333333,1.1037037037,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_b215da0a15d5e83f"]={"mods/codex/cod20_appearance_v069/g267",0.0593220339,0.2187500000,1.1186440678,1.4375000000},
["mods/codex/cod20_xp_v057/classic_zh_labels_b55d3ea0ee0fdefa"]={"mods/codex/cod20_appearance_v069/g268",0.0395480226,0.2333333333,1.0790960452,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_b5f519a4163370cf"]={"mods/codex/cod20_appearance_v069/g269",0.0804597701,0.2333333333,1.1609195402,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_b8444324178d25d4"]={"mods/codex/cod20_appearance_v069/g270",0.0362694301,0.2333333333,1.0725388601,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_bace16cd07690c9f"]={"mods/codex/cod20_appearance_v069/g271",0.0360824742,0.2333333333,1.0721649485,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_bd82d5a319ff743e"]={"mods/codex/cod20_appearance_v069/g272",0.1206896552,0.2333333333,1.2413793103,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_be2eb26caa75cd12"]={"mods/codex/cod20_appearance_v069/g273",0.1186440678,0.2413793103,1.2372881356,1.4827586207},
["mods/codex/cod20_xp_v057/classic_zh_labels_c22160f1afa398f2"]={"mods/codex/cod20_appearance_v069/g274",0.0391061453,0.2333333333,1.0782122905,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_c4b1169c654c1eb7"]={"mods/codex/cod20_appearance_v069/g275",0.0360824742,0.2333333333,1.0721649485,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_c81995fafdc22cd7"]={"mods/codex/cod20_appearance_v069/g276",0.1186440678,0.2258064516,1.2372881356,1.4516129032},
["mods/codex/cod20_xp_v057/classic_zh_labels_cb723b11a735b5a2"]={"mods/codex/cod20_appearance_v069/g277",0.0593220339,0.2187500000,1.1186440678,1.4375000000},
["mods/codex/cod20_xp_v057/classic_zh_labels_cf92cbd9ed8bc9ed"]={"mods/codex/cod20_appearance_v069/g278",0.0482758621,0.2333333333,1.0965517241,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_d3c8c61f1ac7653a"]={"mods/codex/cod20_appearance_v069/g279",0.0393258427,0.2333333333,1.0786516854,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_d83be1c709e711ad"]={"mods/codex/cod20_appearance_v069/g280",0.0603448276,0.2258064516,1.1206896552,1.4516129032},
["mods/codex/cod20_xp_v057/classic_zh_labels_d8b1e903e31c994d"]={"mods/codex/cod20_appearance_v069/g281",0.0795454545,0.2333333333,1.1590909091,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_d98d745218e5e6e4"]={"mods/codex/cod20_appearance_v069/g282",0.1186440678,0.2333333333,1.2372881356,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_db754be04b156f56"]={"mods/codex/cod20_appearance_v069/g283",0.0217391304,0.2258064516,1.0434782609,1.4516129032},
["mods/codex/cod20_xp_v057/classic_zh_labels_ddd89fa696f0d08f"]={"mods/codex/cod20_appearance_v069/g284",0.0593220339,0.2333333333,1.1186440678,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_de6702a7f26ff947"]={"mods/codex/cod20_appearance_v069/g285",0.1186440678,0.2333333333,1.2372881356,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_df160ba97476dd14"]={"mods/codex/cod20_appearance_v069/g286",0.0391061453,0.2333333333,1.0782122905,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_dff8f0baf7f5070f"]={"mods/codex/cod20_appearance_v069/g287",0.0514705882,0.2333333333,1.1029411765,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_e1596d7dfbeb38cb"]={"mods/codex/cod20_appearance_v069/g288",0.0482758621,0.2413793103,1.0965517241,1.4827586207},
["mods/codex/cod20_xp_v057/classic_zh_labels_e5e6c9c835ffb73e"]={"mods/codex/cod20_appearance_v069/g289",0.1166666667,0.2413793103,1.2333333333,1.4827586207},
["mods/codex/cod20_xp_v057/classic_zh_labels_e78a46eeaec42d18"]={"mods/codex/cod20_appearance_v069/g290",0.0395480226,0.2333333333,1.0790960452,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_eb9ba1ae401d14ae"]={"mods/codex/cod20_appearance_v069/g291",0.1228070175,0.2333333333,1.2456140351,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_ebcf3d21d8251608"]={"mods/codex/cod20_appearance_v069/g292",0.0397727273,0.2333333333,1.0795454545,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_f1fa8e6c987218a4"]={"mods/codex/cod20_appearance_v069/g293",0.0397727273,0.2333333333,1.0795454545,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_f428c6cec9fba622"]={"mods/codex/cod20_appearance_v069/g294",0.0795454545,0.2333333333,1.1590909091,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_f5c38620a136ab76"]={"mods/codex/cod20_appearance_v069/g295",0.0542635659,0.2333333333,1.1085271318,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_f825aaecc4ce5469"]={"mods/codex/cod20_appearance_v069/g296",0.0619469027,0.2333333333,1.1238938053,1.4666666667},
["mods/codex/cod20_xp_v057/classic_zh_labels_fbdf92016faf83e7"]={"mods/codex/cod20_appearance_v069/g297",0.1206896552,0.2258064516,1.2413793103,1.4516129032},
["mods/codex/cod20_xp_v057/digit_0_fill"]={"mods/codex/cod20_appearance_v069/g298",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_xp_v057/digit_1_fill"]={"mods/codex/cod20_appearance_v069/g299",0.2916666667,0.2500000000,1.5833333333,1.5000000000},
["mods/codex/cod20_xp_v057/digit_2_fill"]={"mods/codex/cod20_appearance_v069/g300",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_xp_v057/digit_3_fill"]={"mods/codex/cod20_appearance_v069/g301",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_xp_v057/digit_4_fill"]={"mods/codex/cod20_appearance_v069/g302",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_xp_v057/digit_5_fill"]={"mods/codex/cod20_appearance_v069/g303",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_xp_v057/digit_6_fill"]={"mods/codex/cod20_appearance_v069/g304",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_xp_v057/digit_7_fill"]={"mods/codex/cod20_appearance_v069/g305",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_xp_v057/digit_8_fill"]={"mods/codex/cod20_appearance_v069/g306",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_xp_v057/digit_9_fill"]={"mods/codex/cod20_appearance_v069/g307",0.2500000000,0.2500000000,1.5000000000,1.5000000000},
["mods/codex/cod20_xp_v057/digit_plus_fill"]={"mods/codex/cod20_appearance_v069/g308",0.3500000000,0.3500000000,1.7000000000,1.7000000000},
["mods/codex/cod20_xp_v057/sprite_exparrow_fill"]={"mods/codex/cod20_appearance_v069/g309",0.3500000000,0.2187500000,1.7000000000,1.4375000000},
["mods/codex/cod20_xp_v057/sprite_exparrow_ghost"]={"mods/codex/cod20_appearance_v069/g310",0.3500000000,0.2187500000,1.7000000000,1.4375000000},
["mods/codex/cod20_xp_v057/sprite_exptext_fill"]={"mods/codex/cod20_appearance_v069/g311",0.1346153846,0.2187500000,1.2692307692,1.4375000000},
["mods/codex/cod20_xp_v057/sprite_exptext_ghost"]={"mods/codex/cod20_appearance_v069/g312",0.1346153846,0.2187500000,1.2692307692,1.4375000000},
["mods/codex/cod20_xp_v057/sprite_ghost_exparrow_ghost"]={"mods/codex/cod20_appearance_v069/g313",0.1944444444,0.1029411765,1.3888888889,1.2058823529},
["mods/codex/cod20_xp_v057/sprite_ghost_exptext_ghost"]={"mods/codex/cod20_appearance_v069/g314",0.0603448276,0.1029411765,1.1206896552,1.2058823529},
["mods/codex/cod20_xp_v057/sprite_initial_exptext_fill"]={"mods/codex/cod20_appearance_v069/g315",0.0546875000,0.1029411765,1.1093750000,1.2058823529},
["mods/codex/cod20_xp_v057/sprite_initial_exptext_ghost"]={"mods/codex/cod20_appearance_v069/g316",0.0546875000,0.1029411765,1.1093750000,1.2058823529},
},chains={
[2]={normal={"mods/codex/cod20_appearance_v069/fill_normal",132.8188775509,117.4468085105,0.1785714286,-0.0892857143},medium={"mods/codex/cod20_appearance_v069/fill_medium",133.7837837841,134.3433179727,-0.8064516129,0.4435483871},heavy={"mods/codex/cod20_appearance_v069/fill_heavy",133.5524040123,128.3749828679,-2.0581113801,0.4842615012},installation={"mods/codex/cod20_appearance_v069/fill_installation",135.5784899512,127.1363602476,0.3422053232,0.2661596958},turret={"mods/codex/cod20_appearance_v069/fill_turret",135.5784899512,127.1363602476,0.3422053232,0.2661596958},},
[3]={normal={"mods/codex/cod20_appearance_v069/rim_normal",132.8188775509,117.4468085105,0.1785714286,-0.0892857143},medium={"mods/codex/cod20_appearance_v069/rim_medium",133.7837837841,134.3433179727,-0.8064516129,0.4435483871},heavy={"mods/codex/cod20_appearance_v069/rim_heavy",133.5524040123,128.3749828679,-2.0581113801,0.4842615012},installation={"mods/codex/cod20_appearance_v069/rim_installation",135.5784899512,127.1363602476,0.3422053232,0.2661596958},turret={"mods/codex/cod20_appearance_v069/rim_turret",135.5784899512,127.1363602476,0.3422053232,0.2661596958},},
}}
local ID='cod20_appearance.'
local saved_defaults={
 ["chain_quick"]=1,
 ["caption"]=false,
 ["chain_edge"]=2.4,
 ["chain_glow"]=60,
 ["chain_mode"]=2,
 ["chain_radius"]=12,
 ["edge"]=1.2,
 ["enabled"]=true,
 ["font_B"]=81,
 ["font_G"]=236,
 ["font_R"]=230,
 ["font_glow_style"]=1,
 ["font_preset"]=8,
 ["font_color_preset"]=1,
 ["glow"]=0,
 ["heavy_B"]=91,
 ["heavy_G"]=91,
 ["heavy_R"]=255,
 ["heavy_preset"]=1,
 ["installation_B"]=44,
 ["turret_B"]=255,
 ["installation_G"]=183,
 ["turret_G"]=218,
 ["installation_R"]=255,
 ["turret_R"]=133,
 ["installation_preset"]=1,
 ["turret_preset"]=1,
 ["medium_B"]=68,
 ["medium_G"]=227,
 ["medium_R"]=255,
 ["medium_preset"]=1,
 ["normal_B"]=230,
 ["normal_G"]=232,
 ["normal_R"]=230,
 ["normal_preset"]=1,
 ["preview"]=false,
 ["radius"]=13,
 ["reset"]=false,
 ["use_external"]=false,
 ["white"]=0,
}
local kinds={'normal','medium','heavy','installation','turret'}
local function integer(value, fallback, max)
 if type(value)~='number' or value~=value then return fallback end
 return math.floor(math.max(0,math.min(max,value))+.5)
end

return function(sr,Font,stock_font,stock_chains,report,locale,caption_style,legacy_preferences,star157)
 local function tr(en,zh,tw)
  if locale=='en' then return en end
  return locale=='zh-Hant' and (tw or zh) or zh
 end
 local R={font=stock_font,chains=stock_chains}
 local values,defs,accepted={}, {}, {}
 local api,dirty,last_preview,last_signature
 local dirty_fields={};local revision=0;local last_pending={};local preview_revision=-1
 caption_style=caption_style==2 and 2 or 1
 local key_defs={};local no_pending={};local migration_done=false
 local function font_decode(v)v=integer(v,1,8);return v==1 and 8 or v-1 end
 local function persisted(key)
  if type(legacy_preferences)~='string'then return nil end
  return legacy_preferences:match('^cod20_appearance%.'..key..'\t([^\r\n]+)')or legacy_preferences:match('[\r\n]cod20_appearance%.'..key..'\t([^\r\n]+)')
 end
 local title=tr('MW Kill Feedback Customization','MW击杀反馈自定义','MW擊殺回饋自訂')
 local section=title
 local group='cod20_feedback.appearance'

 local function add(key,kind,label,default,max,desc,choices,min,step)
  if saved_defaults[key]~=nil then default=saved_defaults[key] end
  defs[#defs+1]={key=key,spec={type=kind,label=label,default=default,min=max and (min or 0),max=max,step=max and (step or 1),
    description=desc,choices=choices,mod=section,mod_id=group}}
  key_defs[key]=true
 end
 add('enabled','toggle',tr('Use saved customization','启用自定义'),false)
 add('preview','toggle',tr('Persistent preview','实时预览'),false,nil,
   tr('Apply to keep the preview visible after closing MDL.','应用后关闭 MDL，预览仍持续显示。'))
 add('use_external','toggle',tr('Use deployed preset as fallback','允许使用已部署的预设'),true)
 add('reset','toggle',tr('Reset both styles to defaults','恢复两种风格默认样式'),false,nil,
   tr('Turn on and Apply. Restore the saved module default caption/XP and KillChains colors and glow for both styles. Other settings and preview stay unchanged.','开启后点击应用，只恢复两种风格字幕、XP 和 KillChains 的当前模组默认颜色及光效；保留预览和其它设置。'))

 local presets={
  {230,236,81},{255,163,87},{96,145,255},{104,221,255},{255,188,224},{255,255,255},
 }
 local palette={tr('Manual RGB','手动 RGB'),tr('Yellow','黄色'),tr('Orange','Orange #FFA357'),
  tr('Blue','蓝色'),tr('Sky blue','天蓝色'),tr('Light pink','浅粉色'),tr('White','白色')}
 local function rgb(key,en,zh,r,g,b)
  local label=tr(en,zh)
  local choices=palette
  if key=='font'then choices={tr('Default','默认','預設')};for i,v in ipairs(palette)do choices[i+1]=v end end
  add(key=='font'and'font_color_preset'or key..'_preset','choice',label..tr(' color preset',' 颜色预设'),1,nil,
   tr('Default restores the current caption style and its glow. Manual RGB uses the sliders below.','默认会恢复当前字幕风格的颜色与光效；手动 RGB 使用下方滑条。'),choices)
  for i,channel in ipairs({'R','G','B'}) do
   add(key..'_'..channel,'slider',label..' '..channel,({r,g,b})[i],255)
  end
 end
 local function glow(key,radius,edge,max_radius,max_edge)
  add(key..'glow','slider',tr('Glow strength (%)','泛光强度（%）'),0,100)
  add(key..'radius','slider',tr('Glow range','泛光范围'),radius,max_radius,
   tr('Blend between the near and far glow masks.','调节近端与远端泛光的比例。'),nil,1,1)
  add(key..'edge','slider',tr('Glow edge width','泛光边缘宽度'),edge,max_edge,
   tr('Adjust the visible width of the soft edge.','调节柔边可见宽度。'),nil,0,.1)
 end
 section=tr('Captions and XP','字幕和 XP')
 group='cod20_appearance.captions'
 add('caption','toggle',tr('Customize captions and XP','自定义字幕和 XP'),true)
 add('font_glow_style','choice',tr('Glow style','泛光风格'),1,nil,
   tr('Manual uses the sliders below. Soft and Holographic use the website preset values.',
      '手动模式使用下方滑条。柔光与全息采用网站预设数值。'),
   {tr('Manual','手动'),tr('Off','关闭'),tr('Soft','柔光'),tr('Holographic','全息')})
 glow('',13,1.2,28,4)
 add('white','slider',tr('White highlight (%)','白色高光（%）'),0,100)
 rgb('font','Caption and XP','字幕和 XP',230,236,81)

 section=tr('KillChains icons','KillChains 图标')
 group='cod20_appearance.killchains'
 add('chain_mode','choice',tr('KillChains style','KillChains 图标样式'),1,nil,nil,
   {tr('Previous appearance','原有外观'),tr('Full recolor','整枚染色'),tr('White core and colored outline','白芯彩边')})
  add('chain_quick','choice',tr('KillChains appearance preset','KillChains 快捷方案'),1,nil,
   tr('Default restores colors and glow for the selected icon style. Editing a value returns to Custom.','默认恢复当前图标风格的颜色与光效；修改参数后切回自定义。'),
   {tr('Default','默认','預設'),tr('Custom','自定义')})
  glow('chain_',12,2.4,24,6)
 rgb('normal','Normal','普通',230,232,230)
 rgb('medium','Medium','中型',255,227,68)
 rgb('heavy','Heavy','重型',255,91,91)
 rgb('installation','Structure destroyed','构筑破坏',255,183,44)
 rgb('turret','Turret destroyed icon','炮台摧毁图标',133,218,255)
 function R.register(host,live)
  if host.provider~='MDL' then return end
  if api~=host then api=host;accepted={} end
  for _,row in ipairs(defs) do
   local key=row.key
   local id=ID..key
   if not accepted[key] then
    local ok,why=host.register_option(id,row.spec)
    if not ok then report('appearance_menu_rejected',id..' '..tostring(why));return false end
    local hooked,reason=host.on_change(id,function(value)
     if api~=host or not live(host) then return end
     values[key]=value
     if key=='font_color_preset'then values.font_preset=font_decode(value);dirty_fields.font_preset=true end
     dirty_fields[key]=true;dirty=true
    end)
    if hooked==false then report('appearance_menu_rejected',id..' '..tostring(reason));return false end
    accepted[key]=true
   end
   values[key]=host.get(id)
  end
  -- Migrate once using the existing rb preferences read; never infer a new palette index from an old one.
  local selected=values.font_color_preset or 1
  if not migration_done and persisted('font_color_preset')==nil and selected==1 then
   local old=tonumber(persisted('font_preset'))
   if old and old>=1 and old<=7 and old%1==0 then selected=old+1
   else
    for _,key in ipairs{'font_R','font_G','font_B','glow','radius','edge','white','font_glow_style'}do
     if values[key]~=saved_defaults[key]then selected=2;break end
    end
   end
  end
  values.font_color_preset=selected;values.font_preset=font_decode(selected);host.set(ID..'font_color_preset',selected)
  local quick=values.chain_quick or 1
  if not migration_done and persisted('chain_quick')==nil and quick==1 then
   local fields={'chain_glow','chain_radius','chain_edge'}
   for _,kind in ipairs(kinds)do for _,suffix in ipairs{'_preset','_R','_G','_B'}do fields[#fields+1]=kind..suffix end end
   for _,key in ipairs(fields)do if values[key]~=saved_defaults[key]then quick=2;break end end
  end
  if quick==1 then
   for _,kind in ipairs(kinds)do for _,suffix in ipairs{'_preset','_R','_G','_B'}do
    local k=kind..suffix
    if values[k]~=saved_defaults[k] then values[k]=saved_defaults[k];host.set(ID..k,values[k])end
   end end
  end
  values.chain_quick=quick;host.set(ID..'chain_quick',quick)
  migration_done=true;legacy_preferences=nil
  if values.preview==true then host.set(ID..'preview',false);values.preview=false end
  dirty=true
  return true
 end

 local function color(read,key)
  local preset=presets[integer(read(key..'_preset'),1,#palette)-1]
  if preset then return preset[1],preset[2],preset[3] end
  return integer(read(key..'_R'),255,255),integer(read(key..'_G'),255,255),integer(read(key..'_B'),255,255)
 end
 local glow_profiles={[2]={0,13,1.2},[3]={43,8,.5},[4]={68,13,1.2}}
 local function style(read,preview)
  local font,chains
  if read('reset')==true then
   -- Preview a reset using the same appearance baseline Apply will persist.
   local pending_read=read
   read=function(key)
    if key=='reset' then return false end
    if key~='preview' and saved_defaults[key]~=nil then return saved_defaults[key] end
    return pending_read(key)
   end
  end
  if read('use_external')~=false then font,chains=stock_font,stock_chains end
  if preview and read('enabled')~=true and read('use_external')==false then
   local restored=true
   for _,row in ipairs(defs)do
    local key=row.key
    if key~='enabled' and key~='use_external' and key~='preview' and key~='reset'
     and read(key)~=row.spec.default then restored=false;break end
   end
   if restored then return nil,nil end
  end
  if not preview and read('enabled')~=true then return font,chains end
  if read('font_preset')==8 then font=nil
  elseif read('caption')==true then
   local r,g,b=color(read,'font')
   local highlight=integer(read('white'),0,100)
   local level,radius,edge=integer(read('glow'),0,100),integer(read('radius'),13,28),read('edge')
   local profile=glow_profiles[read('font_glow_style')]
   if profile then level,radius,edge=profile[1],profile[2],profile[3] end
   font=Font.custom(sr,r,g,b,highlight,level,radius,edge,Assets.glyphs,report)
  end
  local mode=read('chain_mode')
  if mode==2 or mode==3 then
   local glow=integer(read('chain_glow'),0,100)/100
   local spread=(math.max(1,integer(read('chain_radius'),12,24))-1)/23
   local width=Font.edge_weight(read('chain_edge'),6,2.4)
   local edge=mode==3 and width or glow*width
   chains={}
   for _,key in ipairs(kinds) do
    local r,g,b=color(read,key)
    local source=Assets.chains[mode][key]
    chains[key]={name=source[1],width=source[2],height=source[3],ox=source[4],oy=source[5],
      vectors={{edge,r/255,g/255,b/255},{glow*(1-spread),r/255,g/255,b/255},
               {glow*spread,r/255,g/255,b/255},
               {1,mode==3 and 1 or r/255,mode==3 and 1 or g/255,mode==3 and 1 or b/255}}}
   end
  end
  return font,chains
 end
 local font_fields={font_R=true,font_G=true,font_B=true,font_glow_style=true,glow=true,radius=true,edge=true,white=true}
 local chain_fields={chain_glow=true,chain_radius=true,chain_edge=true}
 for _,kind in ipairs(kinds)do for _,suffix in ipairs({'_R','_G','_B','_preset'})do chain_fields[kind..suffix]=true end end
 local function touched(fields,names)for key in pairs(names)do if fields[key]then return true end end;return false end
 local function prepared_read(read,fields)
  local override={}
  local font_default=read('font_preset')==8
  if font_default and not fields.font_preset and touched(fields,font_fields)then font_default=false;override.font_preset=1 end
  local chain_default=read('chain_quick')==1
  if chain_default and not fields.chain_quick and touched(fields,chain_fields)then chain_default=false;override.chain_quick=2 end
  if font_default then
   local rgb=caption_style==2 and{255,194,21}or{230,236,81}
   override.font_R,override.font_G,override.font_B=rgb[1],rgb[2],rgb[3]
   override.font_glow_style=1;override.glow=0;override.radius=13;override.edge=1.2;override.white=0
  elseif fields.font_preset then
   local p=presets[integer(read('font_preset'),1,7)-1]
   if p then override.font_R,override.font_G,override.font_B=p[1],p[2],p[3]end
  end
  if not font_default and fields.font_glow_style then
   local p=glow_profiles[read('font_glow_style')]
   if p then override.glow,override.radius,override.edge=p[1],p[2],p[3]end
  end
  if chain_default then
   local rgb=read('chain_mode')==1 and{normal={230,232,230},medium={255,227,68},heavy={255,91,91},installation={255,183,44},turret={133,218,255}}
    or{normal={230,232,230},medium={255,227,68},heavy={255,91,91},installation={255,183,44},turret={133,218,255}}
   override.chain_glow=60;override.chain_radius=12;override.chain_edge=2.4
   for _,kind in ipairs(kinds)do
    override[kind..'_preset']=1
    for i,ch in ipairs({'R','G','B'})do override[kind..'_'..ch]=rgb[kind][i]end
   end
  else
   for _,kind in ipairs(kinds)do if fields[kind..'_preset']then
    local p=presets[integer(read(kind..'_preset'),1,7)-1]
    if p then for i,ch in ipairs({'R','G','B'})do override[kind..'_'..ch]=p[i]end end
   end end
  end
  return function(key)local v=override[key];if v~=nil then return v end;return read(key)end,override
 end
 function R.set_style(style)
  style=style==2 and 2 or 1
  if caption_style~=style then caption_style=style;if values.font_preset==8 then dirty=true end end
 end
 function R.apply()
  if not dirty then return false end
  dirty=false
  if values.reset==true then
   local fields={enabled=true,use_external=true,caption=true,font_glow_style=true,
    glow=true,radius=true,edge=true,white=true,chain_mode=true,chain_quick=true,font_color_preset=true,
    chain_glow=true,chain_radius=true,chain_edge=true}
   for _,kind in ipairs({'font','normal','medium','heavy','installation','turret'})do
    for _,suffix in ipairs({'_preset','_R','_G','_B'})do fields[kind..suffix]=true end
   end
   for _,row in ipairs(defs)do if fields[row.key]then api.set(ID..row.key,row.spec.default);values[row.key]=row.spec.default end end
   api.set(ID..'reset',false);values.reset=false;dirty_fields={}
  end
  values.font_preset=font_decode(values.font_color_preset)
  local read,overrides=prepared_read(function(key)return values[key]end,dirty_fields)
  for key,v in pairs(overrides)do if values[key]~=v then
   if key=='font_preset'then local selected=v==8 and 1 or v+1;api.set(ID..'font_color_preset',selected);values.font_color_preset=selected
   else api.set(ID..key,v)end
   values[key]=v
  end end
  R.font,R.chains=style(read,false)
  dirty_fields={};revision=revision+1
  if values.enabled==true then R.snapshot={font=R.font,chains=R.chains}
  else local pf,pc=style(read,true);R.snapshot={font=pf,chains=pc}end;R.revision=revision
  last_preview=nil;last_signature=nil;last_pending={};preview_revision=-1
  return true
 end
 function R.preview_requested(pending)
  local v=pending and pending[ID..'preview']
  if v~=nil then return v==true end
  return values.preview==true
 end
 function R.preview(pending,visible)
  local function read(key)
   if key=='font_preset'then local v=pending and pending[ID..'font_color_preset'];if v~=nil then return font_decode(v)end end
   local v=pending and pending[ID..key];if v~=nil then return v end;return values[key]
  end
  if visible==false or read('preview')~=true then last_preview=nil;last_pending={};preview_revision=-1;return end
  -- Applied values are already compiled. Only unsaved appearance changes require a new snapshot.
  local count,changed=0,preview_revision~=revision
  for id,v in pairs(pending or no_pending)do
   local key=id:sub(1,#ID)==ID and id:sub(#ID+1)
   if key and key_defs[key]and key~='preview'then
    count=count+1;if last_pending[key]~=v then changed=true end
   end
  end
  if count==0 then if next(last_pending)then last_pending={}end;preview_revision=revision;last_preview=R.snapshot;return last_preview end
  local previous_count=0;for _ in pairs(last_pending)do previous_count=previous_count+1 end
  if count~=previous_count then changed=true end
  if changed then
   local fields={}
   for id in pairs(pending or no_pending)do local key=id:sub(1,#ID)==ID and id:sub(#ID+1);if key and key_defs[key]and key~='preview'then fields[key]=true;if key=='font_color_preset'then fields.font_preset=true end end end
   local prepared=prepared_read(read,fields)
   local font,chains=style(prepared,true);last_preview={font=font,chains=chains}
   last_pending={};for key in pairs(fields or{})do if key_defs[key]then last_pending[key]=read(key)end end
   preview_revision=revision
  end
  return last_preview
 end
 return R
end
