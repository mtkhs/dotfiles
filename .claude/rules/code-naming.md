---
paths:
  - "**/*.{ts,tsx,mts,cts,js,jsx,mjs,cjs}"
  - "**/*.{c,cc,cpp,cxx,h,hpp}"
  - "**/*.{py,go,rb,ps1,sh,bash}"
---

# コードの中の命名ルール

どの名前にも当てる原則は `naming.md`。言語の慣習（大文字小文字・区切り）と食い違う時は、言語の慣習に従う。

| 対象 | 決まり | 例 |
|---|---|---|
| クラス | 名詞。人が思い浮かべられる物・概念か、切り出した 1 つの目的の名前 | `Shop`、`Body` |
| ロールを表す語 | Java・Ruby・GoF にある用語を使う | `Listener`・`Handler`・`Observer`・`Strategy` |
| メソッド | 動詞で始める。外から呼ぶメソッドは、手段ではなく目的で付ける | `register`（`getOrCreate` は private に留める） |
| 値を返すメソッド | `get`・`find` の後ろに、返す物の名詞を置く。`get` は保持している物を返す、`find` は探索を伴う | `getOwner`、`findPath` |
| 計算して返すメソッド | `compute` で始める | `computeMoveNumbers` |
| 文字列にして返す関数 | 目的で動詞を選ぶ。物・状態を人が読む文にするのは `describe`、数値・日時を書式に整えるのは `format` | `describeStatus`、`formatMedalChange` |
| 別の型に変えて返す関数 | `to` で始める | `toGrid` |
| 範囲・条件を表す語 | 決め方が読める語にする | `Nearest`・`WithinReach`（`Near` は使わない） |
| イベント | 呼ばれるタイミングを言う。リクエストは `on<動詞>Requested`、始まりと終わりのある処理は `Started`・`Finished`・`Changed`。過去分詞だけの名前は、瞬間が 1 つに決まるイベントに限る | `onWalkRequested`、`onLoadFinished`、`onSeatTaken` |
