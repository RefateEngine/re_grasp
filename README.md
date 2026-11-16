# re_grasp

**Refate Grasp** — プレイヤーのクリック入力(左クリック / 右クリック)を検知・追跡するデータパックです。

アイテムに専用のコンポーネントを付与するだけで、右クリックの「押した瞬間・押している間・離した瞬間」と、左クリックの「押した瞬間」をスコアボードで取得できます。

## 動作環境

- Minecraft Java Edition（`pack_format: 121`）

## 導入

1. このフォルダをワールドの `datapacks/` に配置します。
2. `/reload` を実行します（`re_grasp:load` が自動で実行され、スコアボードが作成されます）。

アンインストールするときは `function re_grasp:uninstall` を実行してからデータパックを外してください。

> [!NOTE]
> 旧バージョンからアップデートした際は、オブジェクト名が `re_grasp_rmbEnter` → `re_grasp.rmb.enter` のように変わっています。`function re_grasp:uninstall` は旧バージョンのオブジェクトも削除するので、一度実行してから `/reload` してください。

## 使い方

### 1. アイテムを用意する

クリックを検知したいアイテムに、以下のコンポーネントを付与します。

```mcfunction
[piercing_weapon={dismounts:false},consumable={consume_seconds:999999999},use_effects={speed_multiplier:1,can_sprint:true},attack_range={max_reach:0},enchantments={"re_grasp:":1},enchantment_glint_override=false,tooltip_display={hidden_components:["enchantments"]}]
```

| コンポーネント | 役割 |
| --- | --- |
| `piercing_weapon` | 左クリックを `post_piercing_attack` として検知するため |
| `consumable` | 右クリックを長押しし続けられるようにするため |
| `use_effects` | 使用中の移動速度低下・ダッシュ不可を打ち消すため |
| `attack_range` | 左クリックで実際に攻撃が当たらないようにするため |
| `enchantments={"re_grasp:":1}` | 検知対象のアイテムであることを示すマーカー |
| `enchantment_glint_override` / `tooltip_display` | エンチャントの光沢とツールチップを隠すため |

サンプルとして、棒を入手する関数を用意しています。

```mcfunction
function re_grasp:item/example
```

### 2. 毎tick追跡する

クリックを追跡したいプレイヤーを実行者にして、`re_grasp:track/` を **毎tick** 実行します。

```mcfunction
execute as @a run function re_grasp:track/
```

### 3. スコアを参照する

`re_grasp:track/` 実行後、以下のスコアが `1`（該当しなければ `0`）になります。

| スコア | 内容 |
| --- | --- |
| `re_grasp.rmb.enter` | 右クリックを押した瞬間 |
| `re_grasp.rmb.on` | 右クリックを押している間 |
| `re_grasp.rmb.exit` | 右クリックを離した瞬間 |
| `re_grasp.lmb.enter` | 左クリックを押した瞬間 |

```mcfunction
execute if score @s re_grasp.rmb.enter matches 1 run say 右クリックした！
```

## デバッグ

`re_grasp:track/` の後に実行すると、検知した入力をチャットに表示します。

```mcfunction
function re_grasp:show/log
```

## 制限事項

- 検知は実際のクリックより 1tick 遅れます。クリックは進捗・エンチャントが検知して内部スコアに溜め、次の `re_grasp:track/` でスコアに反映するためです。
- 左クリックの長押し（`lmb.on` / `lmb.exit`）には未対応です。
- `re_grasp.rmb.raw` / `re_grasp.lmb.raw` は内部処理用のスコアです。直接参照しないでください。

## ライセンス

[MIT License](LICENSE) © 2026 RefateEngine
