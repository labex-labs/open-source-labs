# 入れ子になった JavaScript オブジェクトと配列を再帰的に凍結する

このステップでは、配列を凍結すると、その中の配列も保護されるかを確認します。`Object.freeze()` を1回呼び出して凍結されるのは、その引数だけです。入れ子の配列は別のオブジェクトです。

## 入れ子の各オブジェクトをたどる

ターミナルで演習用ファイル `example.js` を作成します。通常のデータオブジェクトと配列を使い、入れ子の値は列挙可能な文字列キーの下に格納してください。

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
function deepFreeze(value, seen = new WeakSet()) {
  if (value === null || typeof value !== "object" || seen.has(value)) {
    return value;
  }
  seen.add(value);
  for (const key of Object.keys(value)) {
    deepFreeze(value[key], seen);
  }
  return Object.freeze(value);
}

module.exports = deepFreeze;
JS
```

最初のチェックでは `null` とプリミティブ値を除外します。`WeakSet` は子要素をたどる前に各オブジェクトを記録するため、循環参照があっても同じオブジェクトを延々とたどりません。ループは `Object.keys()` が返す、自身が持つ列挙可能な文字列キーをたどります。シンボルキーや列挙不可のキーに格納された入れ子の値は、この例の対象外です。

## 厳格モードで外側と内側をテストする

次のコマンドを実行します。JavaScript プログラムの最初の行で厳格モードを有効にしています。各代入には個別のエラーハンドラーがあるため、最初の失敗後も2つ目のテストが実行されます。

```bash
node - <<'JS'
"use strict";
const deepFreeze = require("./example.js");
const val = deepFreeze([1, [2, 3]]);
try { val[0] = 3; } catch (error) { console.log(error.name); }
try { val[1][0] = 4; } catch (error) { console.log(error.name); }
console.log(JSON.stringify(val));
JS
```

代入が2回拒否された後、変更されていない配列が表示されます。

```text
TypeError
TypeError
[1,[2,3]]
```

最初の `TypeError` は外側の配列に関するものです。2つ目は入れ子の配列も凍結されていることを示します。厳格モードでなければ、これらの書き込みはエラーを出さずに失敗することがあります。
