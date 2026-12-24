# 0.4.170 素材定位

从 [资源表](../reference/resources.csv) 按 layer、resource_id 和语言查主数据与 GPU 哈希。大表需 Git LFS。对照 [布局](../layout.json) 选择组合，同名 patch 在不同目录可能用途不同。

- [Appearance68](../assets/Appearance68/) · [Lua](../src/modules/Appearance68/)
- [ArmorIconImages63](../assets/ArmorIconImages63/)
- [Bitmap1080p](../assets/Bitmap1080p/) · [Lua](../src/modules/Bitmap1080p/)
- [Bitmap2K](../assets/Bitmap2K/) · [Lua](../src/modules/Bitmap2K/)
- [Bitmap4K](../assets/Bitmap4K/) · [Lua](../src/modules/Bitmap4K/)
- [COD16Counter](../assets/COD16Counter/) · [Lua](../src/modules/COD16Counter/)
- [COD20](../assets/COD20/)
- [FeedbackImages](../assets/FeedbackImages/)
- [FrameImages43](../assets/FrameImages43/)
- [HideNativeCounter](../assets/HideNativeCounter/)
- [ImageLayers57](../assets/ImageLayers57/)
- [KillChainsGlow](../assets/KillChainsGlow/) · [Lua](../src/modules/KillChainsGlow/)
- [SharedData95](../assets/SharedData95/) · [Lua](../src/modules/SharedData95/)
- [StructureFlag](../assets/StructureFlag/) · [Lua](../src/modules/StructureFlag/)

[共享绘图](../src/modules/SharedArt60/) · [位图检查](../tests/bitmapAudit170.py) · [动画检查](../tests/motion170.py)

## 音效

按 [音频表](../reference/audio.json) 的 source、slot、kind 和 sha256 查嵌入点。修改 Lua 后须重查偏移。PCM 仅供对照。槽 24 的原始来源仍待证实。[历史音源](history/historical-audio.csv) 与 [迁移差异](history/migration.csv) 仅供追溯。

|用途|槽位|嵌入次数|对照 PCM（哈希前缀）|
|---|---|---|---|
|shared|12|4|[03521657c928](../reference/audio/03521657c928fb8db63c0ad6c4f6e077fbe49055b10eb6e06ae711440e9ab850.pcm)|
|shared|3|4|[0ba171463dfe](../reference/audio/0ba171463dfe2ec7233e4ccdc3b2bd15ef3a21956f30168cb09edbd7cb661623.pcm)|
|preview|15|4|[1224ba1f1b92](../reference/audio/1224ba1f1b92e8a5107d49a238d3e43b5a2f69d3be011f56a20e3ebfcc28969a.pcm)|
|shared|11|4|[167afb463d6f](../reference/audio/167afb463d6f9dc1d1995a3781da5e60c4071063a9d4c3e32312c9313ed2d947.pcm)|
|shared|21|4|[18b1083f5036](../reference/audio/18b1083f50366c7e577d2e641a071c4db4067dcd7fc07e86761a4a9d887364f8.pcm)|
|shared|31|4|[29bf85ac894d](../reference/audio/29bf85ac894da9c9d0eda7b31e9e37027f34f60696cd737b8209f72d9cd7c48d.pcm)|
|preview|14|4|[2e2c8e6b68aa](../reference/audio/2e2c8e6b68aa33f767ab106e3ce1f184582fa24cff359b81183fea62b607e2bb.pcm)|
|preview|18|4|[35cffd126302](../reference/audio/35cffd1263021fd32c8dcac5e699327a1de1d908df44deb714f7e6de5e66bb21.pcm)|
|preview|11|4|[415d731fd8ac](../reference/audio/415d731fd8acce7f50a65f3db6ec542281029927332f87f2a4ff8330f1f779db.pcm)|
|preview|17|4|[5237e286e3d8](../reference/audio/5237e286e3d82c8b2b3427c08ec2f1c869a3f3a1dc5cf7b84b47d09775ec8337.pcm)|
|shared|15|4|[5a3e3cc010e4](../reference/audio/5a3e3cc010e4593fd8042494c659dd514a2ee0e833ef16d4fa1f05dd0be11d43.pcm)|
|shared|18|4|[6833a12be802](../reference/audio/6833a12be802283cfafe2a8e9537bec71f4cc28bf42fa594c731ce5fd13bc9dd.pcm)|
|preview|16|4|[6c7ab28d99d5](../reference/audio/6c7ab28d99d5dd565588ad6b4190cd138c2f6e1858d524c3e2facfd7f62d6f42.pcm)|
|shared|16|4|[6e4fbea969eb](../reference/audio/6e4fbea969ebec091f67f434112c0b24f6b530b1bb78614a05a9dfeec5c8b5fa.pcm)|
|shared|19,23|8|[7ec8f9cee8d0](../reference/audio/7ec8f9cee8d0fab14dc064b7bf072e3a17e98ffeeb49fc1ed59904414430fae0.pcm)|
|shared|17|4|[8529f8dd5e7e](../reference/audio/8529f8dd5e7ed2b898c957dde96715f9700f65a72bd474f5957c6acc2ba7d62e.pcm)|
|shared|22|4|[8674cca9fab4](../reference/audio/8674cca9fab48365edcd09ce4ae722e69b71bbca878be102ff93a9e26656cdfe.pcm)|
|shared|14|4|[8966bcb238bc](../reference/audio/8966bcb238bcca6ceee11f79818259cc3190c048dff63a4ef8f59e622443e103.pcm)|
|shared|20|4|[9d108a72b2b9](../reference/audio/9d108a72b2b923e675ad45db97da89a754ee45162f39b97c209575881f59732b.pcm)|
|construction|24|4|[bee5831cacc2](../reference/audio/bee5831cacc2ab4b1d104b93b76457228d568414f0e7fb618fd43e8f6eeb1ec7.pcm)|
|shared|32|4|[c0d60850f80a](../reference/audio/c0d60850f80a04ab7fdab98ae7666610176361105b13c75353e5669f50d9d8a4.pcm)|
|preview|1|4|[c3a3f576afc6](../reference/audio/c3a3f576afc6dfb49cc03b6019f646b8eade7f9fa3627a229fc3f056d148e265.pcm)|
|preview|20|4|[c81e63a7dd1a](../reference/audio/c81e63a7dd1a2871250c830ac5ae7e6015fc3bc5a1188ff6627564429e14a1c4.pcm)|
|shared|1,2|8|[c98b02f1132d](../reference/audio/c98b02f1132dfb5b342882c254579baafaa92a7c7672262ea1d190f20cc02574.pcm)|
|preview|12|4|[d745a1fcd069](../reference/audio/d745a1fcd0693ce3895ff5172d493bfbe35c3cfacb6e023c7da113612060a266.pcm)|
|preview|13|4|[d8b0b10e38e7](../reference/audio/d8b0b10e38e7b7ee73064b563278605092fea6478833664ab5c43268ac9eebf9.pcm)|
|shared|13|4|[e31cbfde8446](../reference/audio/e31cbfde844669f3dc6503ba3d5ef64e4ccacba03d100597262726e04862b225.pcm)|
|preview|19|4|[ff277f8e4e04](../reference/audio/ff277f8e4e0493f8d0535328f48d3a398961367aa01e73b4a5fc37cf636e7719.pcm)|
