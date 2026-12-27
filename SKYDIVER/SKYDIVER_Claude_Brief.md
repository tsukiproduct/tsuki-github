# SKYDIVER / Claude 引き継ぎパック
監督：月真猫（Tsukimaneko）　2026-12-28 JST

## 最初に読むもの
1. `01_Documents/01_脚本_確定版.md` — 現時点の監督の意図。旧結末は廃止。
2. `01_Documents/02_設定資料_制作ルール.md` — 画風、キャラ、競技、美術、音響の固定事項。
3. `01_Documents/03_基本プロンプト.md` — 今後使う統合プロンプト。既存生成文の逐語記録ではなく、監督の要望から再整理した作業用の基本文。
4. `01_Documents/04_Claudeへの精査依頼.md` — 問題を先に洗い出すための依頼。勝手に追加生成しない。
5. `04_Edit/SKYDIVER_RoughCut_V3_HQ.mp4` — 元素材から書き直した高品質の仮編集版（ネイティブ848×480/24fps、アップスケールなし）。本番として承認された完成作品ではない。
6. `03_Original_Clips/` — ダウンロード済みの生成動画15本をそのまま収録。旧⑦A/Bは比較・救済素材、新⑦が現行。
7. `02_References/Original_PNG/` — PCに保存されていた高解像度設定資料10枚。実際の生成開始フレームは `Actual_Input_Frames/` に別収録（動画由来の480p、素材のデザイン上の誤りもそのまま）。
8. `05_Review/` — タイムライン確認用コンタクトシート。00–13の元ソースは原則1秒毎、01悪夢と06A/Bは0.5秒ごと、03は2秒ごと（番号ではなくファイル名で解釈）。新⑦は1秒ごと。左上など0秒の設定画は本編ではない。
9. `01_Documents/clip_manifest.csv` — 素材ファイル名、UUID、実測仕様、SHA-256。
10. `04_Edit/edit_v3.csv` — 現行編集のソース範囲、再生速度、タイムライン。 `rebuild_hq.ps1` はその範囲からHQ版を再構築するスクリプト。

## 重要
- 画像や動画を追加生成せず、既存素材と脚本の対応・矛盾を精査すること。
- プロンプトに「一貫性」と書いただけで実際に成立したと判断しない。
- 全生成はKling 4.5 Preview・480p。現時点で元データに真の1080p版はない。高品質書き出しは解像度を水増しせず、余分な圧縮を抑えたもの。
- 以前の個別生成の全文ログはこのパックに含まれていない。基本プロンプトは再構成版、最新⑦の全文は別記。
- 直近の残高確認は1,989 Tapies。追加消費・生成は監督の明示的承認が必要。 
- TapNow project: https://app.tapnow.ai/canvas/102a455e-9047-54e7-90b9-fca11b0b30e2



---

# SKYDIVER — 脚本・監督意図（現行）
監督：月真猫（Tsukimaneko）  
本書は原案と会話中の変更を整理した引き継ぎ用脚本。尺と台詞は演出目安で、台詞の逐語指定がない部分は提案。

## ログライン
空中競技の決勝を前に悪夢を見た選手ジェット。宿敵キリヤの攻撃が予知夢の通りに現実化する寸前、ジェットは運命を変えようとする。しかし、自分の放った暴走するボールから観客とジェットを守ったのはキリヤだった。遠くの爆発を目撃したジェットは、勝利より重い代償を突きつけられる。

## 物語構造
- 起：雷雨の悪夢と目覚め。晴天の現実との対比。
- 承：最高峰の競技の決勝。儀式から試合へ、空中スポーツのルール・危険性・二人の因縁を見せる。
- 転：雷雨、3対3、夢の反復、予知を利用した必殺技の切り替え。得点と引き換えに観客を危険にさらしてしまう。
- 結：敵だったキリヤの救出行動、場外爆発、ジェットの衝撃。祖父による救命改造と復讐の予告。

## ① 悪夢（約12秒の元素材）
雷雨の海上競技場。雷鳴、横殴りの雨、濡れたコートに照明が反射する。ジェット（GODFALL #07）が赤い敵ゴールへ高速飛行し、必殺シュートを放とうとする。上空からキリヤ（DEVIL BUSTERS #01）が急降下し、ラケットでジェットを叩き落とす。地面すれすれへ落ちるジェット。衝突寸前に暗転または目覚めへマッチカット。これはジェットの夢であり、キリヤの夢ではない。

## ② 目覚め（約15秒の元素材）
晴れた朝、宿舎のベッド。白Tシャツ、紺の短パン、裸足のジェットが目を大きく開き、息を呑んで起きる。手を見つめ、窓から海とスタジアムを眺める。競技開始前だとわかる。夢に違和感はあるが結論を先に説明しない。台詞候補「……夢、か。」（未固定）。

## ③ 開幕式（約38秒の元素材）
晴天の海上スタジアム、観客満員。5対5の選手紹介、ジェットとキリヤの視線が交差。ジェットは今朝の夢を思い出し、キリヤは不敵に見つめる。子供たちが両チームのエーテルドライブを渡し、選手が装着する。
競技前の儀式：互いのラケットを交換する案は廃止。ジェットとキリヤは自分のラケットの先端を触れ合わせる。共鳴光が一瞬広がる。その後は離れる。儀式はこの一度だけ。審判がプリズムコアを上空へ投げ、開始の合図。
実況案「人類の英知の結晶、エーテルドライブを我が翼とし、空中のダンスとも称される人類史上最高峰のスポーツ、スカイダイバー。その決勝戦、デビルバスターズ対ゴッドフォール！ それぞれの思いを胸に、ついに人類の頂点が決まります！」
※ 実況の文言は原案を整理したもの。

## ④ 試合開始〜高速空中戦（旧3素材計22秒）
ボールの上昇とともに両チームが飛び上がる。空中の高さを生かしたパス、横移動、回避、ドローンショット、空中格闘、ラケットでの迎撃。選手の手・足・体勢と反力を自然に。得点へ向かう攻防が伝わること。ボールは常に1個。試合中に全員が集合・静止したり、セレモニーを繰り返したりしない。

## ⑤ 反則すれすれの攻撃〜異変（旧3素材計30秒）
デビルバスターズがアグレッシブに攻める。奪球または防御の動作に紛れ、キック、パンチ、ラケットでの打撃を仕掛ける。ジェットは回避するが、味方はダメージを受ける。チームとして救出やパスをつなぐ。
天気が徐々に崩れる。曇天→雨→雷雨、衣服やコートが濡れる。晴天に戻らない。ジェットは夢と同じ状況に気づき始める。
実況案「これは神が、いや悪魔が怒っているのか！ それとも、この試合をさらに盛り上げようというのか！」
3対3の同点へ。数字表示が生成されていなければ、後から実況または編集テロップで明示する。勝手に点差を変えない。

## ⑥ 必殺技／予知夢の回収（旧2素材計24秒＋編集回想）
ボロボロのジェットが赤ゴール前に位置し、味方からのパスを受け、ゴッデスヘイブン（GODDESS HAVEN）の必殺シュートを放とうとする。必殺技名の派手なタイポグラフィはこの場面でのみ許可される。通常は字幕・画面文字なし。
キリヤが上空からラケットで急襲。ジェットの瞳のアップで一瞬止まる。
**回想：目覚め→高速巻き戻し（4〜5倍）→悪夢の中のキリヤの打撃と落下**。観客に予知夢だったことを理解させる。現実の同じ襲撃に戻る。
ジェット「そうはさせるか！！！」姿勢を変え、デビルオブヘイブン（DEVIL OF HAVEN）を放つ。ゴッデスヘイブンとは異なる色のエフェクト。キリヤ「なに！？」。キリヤは低下する。ボールは赤いゴールを通過して観客席へ暴走する。
ジェット「くそ！」。自分の放ったボールを追う。ここでキリヤの意図とボールの運動方向が明確に見えること。

## ⑦ キリヤの選択（改訂版：24秒の元素材）
**旧版「ジェットをラケットで叩き落とす、競技場内でキリヤ爆発、選手全員がキリヤに駆け寄る」は廃止。**
- 暴走するボールは競技場から観客席側へ。ジェットは最高速で追う。
- キリヤが背後から追い付き、ラケットではなく、ジェットの背中のエーテルドライブの取っ手／ハーネスを片手で掴む。
- キリヤはジェットを後方・競技場側へ投げ戻す。ジェットは安全方向へふわりと降下を始める。ラケットで攻撃するのではなく救出の選択。
- キリヤはボールへ追いつき、自分の赤いラケットでボールを競技場側へ弾き返そうとする。ボールの運動とキリヤの反動が逆方向。ボールの勢いが強すぎ、キリヤが観客席を越えて競技場の外へ吹き飛ぶ。観客への被害を避けたことが伝わる位置関係。
- 降下しているジェット「キリヤァァ！！！」。彼の見ている方向とキリヤの落下方向が一致。
- ジェットの背後からのカメラ。場外へ落ちるキリヤが遠目に見える。場外で激しい爆発。
- ジェットの瞳に爆発が反射する極端なアップ。暗転。
※ 救出されたジェットが地面に激突したり、別の場所に突然移動したりしない。キリヤの爆発は場外。赤ゴールや観客席の中で爆発させない。ボールの輪は不要。

## ⑧ 地下工房／次回への引き（18秒の元素材）
薄暗いアジト風の地下医療工房。白髪の老人（キリヤの祖父）が、事故で重傷を負ったキリヤを救命するために機械義肢や顔の修復部を取り付けている。キリヤは元々ロボットではない。人体の一部がつぎはぎのような機械装置になる。生存・修復中であることを示す。老人「直してやるからな、キリヤ……」「ジェット……覚えておれ」。雷鳴で終了。



---

# 制作バイブル

## ビジュアル
日本のオリジナル劇場用2Dセルアニメ。少し可愛らしい顔・大きめの印象的な目・シャープな輪郭と競技者の体格。参考素材の線、髪型、目、配色、セル影、素材感を固定する。写実レンダリング、3DCG風のツヤ、別作品のキャラのコピー、極端なちび化は禁止。画風はユーザーが選んだ黒髪＆銀髪の二人のMidjourney試作から設定画に展開したもの。採用された設定画を優先する。

## キャラクター
GODFALL（ゴッドフォール／神を堕とすもの）：濃紺、シアン、黄金のライン。白い流星と黄色い星。 
- #07 ジェット：黒い逆立った髪、琥珀色の目、主人公、俊敏。試合では濃紺/シアン/黄。私服は白Tシャツ、濃紺短パン、裸足。
- #03 大柄で筋肉質、短い黒髪、褐色肌。 
- #11 赤髪、青い目、活発な女性選手。
- #08 小柄なミント髪、黄系の瞳、女性選手。
- #05 薄紫の髪、眼鏡、細身の男性選手。
DEVIL BUSTERS（デビルバスターズ）：アイボリー、赤、黒、赤い逆三角の胸マーク。
- #01 キリヤ：銀〜淡い青の髪、青い目、リーダー。意図的に凶暴なライバルから救出行動へ。
- #09 赤茶髪、大柄な男性。
- #04 紫髪、活発な女性選手。
- #06 金髪、男性選手。
- #12 濃い青緑のポニーテール、女性選手。
※ チームメンバーの正式な固有名は未決定。番号と特徴で固定する。設定画より生成結果の番号が違う場合は設定画を正とする。
審判：黒白縦縞の長袖、黒パンツ、笛。子供：GODFALL側の茶色ボブの女の子、DEVIL側の赤茶髪の男の子。祖父：白髪、老年、眼鏡、濃い作業コート、機械工学の発明者。キリヤを救命する（生来のロボット設定は廃止）。

## 競技
SKYDIVER（スカイダイバー）：空中でサッカーとテニスの要素を合わせた5対5の競技。空中格闘あり。パス、奪球、防御、シュートが主軸。赤いリングはDEVIL BUSTERS側、シアンのリングはGODFALL側。ゴールにボールを通すと得点。試合終了の詳細なルール・時計やペナルティの詳細は未確定。3対3の同点は確定。試合前だけ両チームのラケットの先端を触れ合わせる。
- AETHER DRIVE（エーテルドライブ）：背中に装着する小型浮遊スラスター、両肩・腰ベルト、二連ノズル。GODFALLはシアン、DEVILは赤。飛翔時に相応の方向に噴射。人体の背面固定・重量・推進と慣性に整合。分身、ノズル増殖、突如着脱や色交換を禁止。
- PADDLE：網のない、固い一枚板の楕円形ラケット。GODFALLは水色の面・黄縁、DEVILは赤。ボールを吸着しない。一人一枚。ラケットの受け渡しはない。
- PRISM CORE（プリズムコア）：虹色の多面体球。シアン、青、紫、ピンク、黄の面。**球体1個のみ。土星状の輪・恒久的な軌道リング・付属物なし。ボールの姿を変えない。** 必殺技の一時的な残光・速度線は球とは別物、技が終わったら消える。
- GODDESS HAVEN：シアン/金の必殺技。DEVIL OF HAVEN：紫/シアンの反転技。両方ジェットの技。文字はこの2技の瞬間のみ演出として許容、字幕・他の文字は原則なし。

## 会場・地理・光
湾岸／海上の大型オーバルスタジアム、中央長方形コート、両端にリングゴール、観客席、透明な防護壁、外周・会場外。構造は固定。光源は晴天の太陽と天空、嵐の雷・競技場灯、ジェット噴射等。会場外爆発と会場内の反射を区別。空中カメラも位置と重力が理解できるように。
時間は決勝の朝→晴天→雲→雨→雷雨。一度濡れた髪・服・床は突然乾かない。傷・汚れは増える方向。雷鳴と露出、雨の流向、遠景の大気遠近、スタジアム照明の反射を物理的に整合。
提案：競技場の地理を固定するため、GODFALL側をX=0、DEVIL BUSTERS側をX=1、外周をX>1と定義し、攻めの方向を越境前後で説明。カメラが180度線をまたぐ場合は俯瞰などで観客を再定位する。これは精査用の座標提案であって完成設定を勝手に改変しない。

## 画面・音響
横16:9、24fps。元素材848×480。Kling 4.5 Previewを使用、480pで節約し外部アップスケールする方針。長尺は上限45秒、1カット＝1フレームに拘らず、動線の連続性優先。試合を細切れ独立生成しない。
演出：意外性のある物理的なカメラ位置、地面すれすれ・選手の脚の間・ラケットの軌道・追従・ドローン、適切な高速移動とカメラの受動的リアクション。無意味なスロー、漫然とした接近、強すぎる加工は禁止。画面は劇場アニメ品質を目指すが、美化やエフェクトの水増しより物理整合性・演技・ドラマを優先。
台詞は自然な日本語、声質・話者・感情固定、口パク対応。必要なら別で音声生成するが監督の許可を取る。AIの自作BGM・自作SEは不要。素材の既存音を優先。追加する音は監督了承の上、ライセンス確認済みの外部素材、または指定の音声生成。追加なき場合は無音でよい。



---

# 基本プロンプト（今後の作業用）
以下は制作の意図を改めて統合したもの。既存動画がこの全文から作られたと主張しない。個別シーンのタイムコードと入出力状態を後ろに追加し、内容が多過ぎる場合は不必要な文を削る。追加生成は決して自動で開始しない。

## English master prompt
```text
SKYDIVER — original theatrical hand-drawn Japanese 2D cel-animated sports drama. 16:9, 24fps. Preserve the approved production design EXACTLY: distinctive readable faces, charming expressive eyes, crisp hand-drawn contour lines, consistent hair silhouettes, flat cel color and controlled shadow shapes, rich painted backgrounds, coherent animation photography. No style drift, no 3D glossy rendering, no redesign. Do not reproduce any existing franchise.

Story and emotional tone in the scene instruction are absolute. Preserve character identity, age, body proportions, uniform, jersey number, palette, logo, equipment, and facial features. Jet #07: spiky black hair, amber eyes, navy/cyan/gold GODFALL suit with white comet and gold star, cyan/gold Aether Drive and solid cyan/gold paddle. Kiriya #01: silver-blue hair, blue eyes, ivory/red/black DEVIL BUSTERS suit with red inverted-triangle logo, red/ivory Aether Drive, solid red paddle. Use approved team model sheets for the other eight players; each exists only once. No unexplained additional players. Maintain physical hand contact, body proportions and plausible joints, fingers and limb counts.

The PRISM CORE is exactly one iridescent faceted sphere with cyan-blue-violet-pink-yellow facets. It does not have Saturn-like rings, permanent orbital bands, attachments, satellites or duplicate spheres. A paddle is a solid flat oval striking surface, without mesh or suction; ball contact is an impact, not adhesion. Effects are transient motion trails or named-shot energy only; never modify the ball geometry. Keep team-specific equipment and jet colors. Thrusters are attached to the player's back by actual straps. Thrust changes velocity, inertia determines follow-through. No teleportation or abrupt pose resets. Flight height, distance, gravity, weight, deceleration, recoil and landing must be legible.

One fixed stadium geography for every shot. The red goal belongs to DEVIL BUSTERS; cyan goal belongs to GODFALL, at opposite ends of one rectangular court. Establish a continuous world coordinate system and preserve the ball position, velocity and direction, player's spatial position, facing, handedness, flight direction, relative distance and goal orientation through every cut. The shot begins exactly where the preceding one ends, or a purposeful cutaway makes any omitted time or movement unambiguous. When crossing the 180-degree axis, show the geometry again in a motivated wide shot. Never repeat an already completed action, re-stage a ceremony, cut to players randomly grouped around the ball, or reset the match. Do not make characters pose for the camera. Track the sport: pass → receipt or interception → reaction → next pass or shot. Every shot changes the match, the character, or the audience's knowledge.

Camera is physically located in the world, not a decorative device. Choose physically plausible lens perspective, camera height, path, occlusion, distance compression or spatial expansion. Reject predictable angles and choose a discovered viewpoint when it makes the action easier to understand. Dynamic tracking, close pursuit, low angle, through-gap framing, ball POV where motivated, and drone-like overhead geography can alternate with readable wide shots, reaction close-ups and precise inserts. Do not compromise legibility to make a shot spectacular. No arbitrary angles, impossible perspective, constant camera shake, excessive blur, gratuitous speed ramps, or discontinuous movement.

Real physical exposure and lighting translated into carefully observed 2D cel animation. Every significant light must have a source: sun, cloud sky, stadium light, lightning, Aether Drive exhaust or a specific explosion. Respect shadow direction, local bounce, falloff, wet-surface reflection, rain movement, distance and atmospheric attenuation. No synthetic HDR, invisible fill light, trendy grade, decorative fog, artificial rim lights or indiscriminate lens flare. Preserve weather progression: sunny → clouds → rain → sustained thunderstorm. Maintain identical stadium structure and player damage/wetness across the scene. Fabric folds, hair clumps, metal and plastic surface behavior, gravity and collision forces follow their actual context. No random scratches, textures or beauty retouching.

Acting through clear anticipation, acceleration, impact and recovery; coherent anatomical movement, follow-through and momentum. Dynamic animation contains information, not merely speed lines. Natural Japanese dialogue only when explicitly specified, precise mouth movement, speaker identity and emotion. No BGM, no unrelated dialogue, no subtitles, no watermarks or extraneous typography. Named special-move typography only when explicitly requested. Keep original sound or use licensed sound as separately approved.

If a production atlas is supplied as starting image, it is DESIGN REFERENCE ONLY. Cut to full-screen action immediately; do not animate the grid, depict all panels, repeat a reference pose, or treat a prone reference character or effect diagram as plot. Remove every reference-only frame in editing. Prefer an actual last frame or explicitly matched shot endpoints for temporal continuity if the model/workflow permits. Do not force long continuous generated sequences to correct impossible geography without checking the output. The result must be viewed and inspected shot-by-shot before approval.
```

## Scene addendum template
```text
SCENE / SHOT:
Narrative purpose:
Previous approved ending frame and source/timecode:
Time/weather/light/damage:
Fixed players present (numbers, uniform, equipment):
World coordinates / who is on which side / screen direction:
Ball start position, velocity vector, target:
Player start positions, velocities, orientation and hands:
Action ordered by seconds (one causal beat at a time):
Camera path and angle (what spatial information does it reveal?):
Ball end position / velocity:
Player end positions / status / facing:
Next shot's matching starting state:
Dialogue / mouth movement / natural sound:
Forbidden actions, props and resets:
Acceptance tests:
```

## 制作上の注意
画像に写実品質を求める元の長文Photographic Realism Protocolは、アニメ画風の固定を損なわない形で「観察するカメラ」「露出」「光源」「重量と素材」「空気」「接触・解剖学」「空間整合」に変換した。実写化の指示に置換しない。カメラの非凡さより、スポーツの因果関係を最初に確認する。



---

# Claudeへの精査依頼（監督からの引き継ぎ）
SKYDIVERの仮編集版V3と元素材を精査してください。最初に生成・再編集を始めないでください。監督の原案は01_脚本_確定版.md、画風・設定は02_設定資料_制作ルール.md、基本プロンプトは03_基本プロンプト.mdです。

## 第1タスク：映像の実査
- V3 HQを通しで見る。その後、各元素材を1〜2秒刻み、問題近辺はフレーム単位で確認する。音声も実際に確認する。コンタクトシートは補助、実際の動きの代用にしない。
- 表（時刻・素材名・元素材時刻・前カット終了状態・次カット開始状態・違反・重症度・残せる範囲・改善策）を作る。観察したことと推測を区別する。
- 選手の同一性、番号、服、ラケット、ボール数と形状、ボール座標/速度/方向、選手の位置/飛翔方向/高さ/視線、左右のゴール、天候、損傷、試合の時系列（得点3対3）、画面の180度ライン、因果、セリフの整合をチェック。
- 映像認識ができない場合は、見たふりをしない。必要な画像抽出方法やファイルを特定して依頼する。

## すでに監督が指摘したこと（最優先）
1. 試合中のショット間で選手とボールの位置がバラバラ。不自然なリセット、飛行方向の矛盾、動きのつながりが壊れている。
2. 試合中にジェットとキリヤまたは別の選手がラケットを近づける謎の場面、全員が集合する場面がある。③の公式儀式は正しい。試合中の再演は不可。
3. 過去の試合映像は遅い、もたつく、空中戦になっていない、非凡さがない。単体が派手でもスポーツとして説明できない。
4. 新⑦にプリズムコアの周囲を回る土星の輪状のエフェクトが出ている。設定上存在しない。削除または無輪の素材へ差し替えが必要。恒久的なリングと一時的な必殺技エフェクトを混同しない。
5. 新⑦の場外落下と爆発の位置が見えづらい。競技場の中で爆発しているように見えたら不合格。キリヤを救った相手として自然に認識できるか。
6. 3対3・必殺技名テキスト・台詞・口パク・救出と降下については、実際の生成出力が脚本通りか未確定。映像と音を聞いて判定。 
7. 生成資料のフレームが動画の先頭に入ることがある。タイムラインから完全に除去する。

## ChatGPTによる実施済みの編集（全修復を保証しない）
V1：既存14素材を粗く連結。
V2：冗長な箇所を詰める、⑥でジェットの目覚め→高速巻き戻し→悪夢の打撃→現在という回想を挿入。
V3：④Cの後半の集合、⑤Aのラケット接近、⑤C中の重複した選手など一部をカット。⑦を24秒再生成して旧⑦A/Bを撤去し、場外爆発版へ交換。結果、依然として試合の連続性に重大な問題があると監督から指摘された。V3を完成作品と見なさない。
旧⑦A/Bは現行脚本と違うので、使うとしても意味を変えない短いカットの救済に限定。

## 第2タスク：0クレジットの救済編集案
元素材を再利用できる範囲と、前後の矛盾を隠すのではなく実際に成立する接続を区別。可用なカットから連続的なボール運動の列を組む。危険な飛躍を俯瞰やリアクションで補うときも視線と位置を検証。該当素材がなければ「不足」と記録し、脚本の必要部分を無断で削らない。エディット案をタイムコードで提示し、監督に承認を取る。

## 第3タスク：最小限の再生成計画（必要な場合だけ）
競技場座標と動線、ボールの経路、選手の出発・到着姿勢をまず設計。必要なら接続用の代表フレームを設計。45秒上限内のまとまりあるシーケンスを検討。ただし長尺も万能ではない。独立カットまたは連続生成の選択は問題ごとに根拠を示す。既存の設定画の輪・誤った番号・競技場内で倒れたキリヤの絵に引きずられないように、場面のリファレンスを整理する。
- 追加生成・有料アクションは事前に消費額と現在残高、生成後残高を提示し、監督承認が得られるまで開始しない。
- 生成した素材は現物を精査し、不合格を隠さない。クレジット節約を優先し、試作を勝手に増やさない。

## 出力希望
日本語で。先に重大な矛盾と修復可能性の正直なレビュー。次に優先順位付きの修復案、カットリスト、残す/捨てる/再生成の明確な区別。あいまいな「素晴らしい」「改善した」で終わらせない。実際の動画に存在しないシーンを存在すると言わない。



---

# 最新⑦の実際の生成プロンプト（2026-12-28 JST、記録）

Kling 4.5 Preview / image_to_video / 480p / 24秒 / 264 Tapies。以下は実際に送信した英文。映像の成功を保証するものではない。

```text
SKYDIVER original theatrical Japanese hand-drawn 2D cel animation, 16:9, 24fps. Use supplied production atlas as DESIGN REFERENCE ONLY; immediately hard-cut from atlas into moving full-screen animation. Never show sheet again, never reproduce its grid, and do not use the prone Kiriya on the court as narrative staging. Match Jet #07 exactly: spiky black hair, amber eyes, navy/cyan/gold flight suit, cyan Aether Drive, cyan solid paddle. Match Kiriya #01 exactly: silver-blue hair, blue eyes, ivory/red/black flight suit, red Aether Drive, red solid paddle. One single 24-second coherent cinematic sequence, internally edited with intentional shot changes, no temporal resets; same storm, same red ring behind them, same stadium, same uninterrupted timeline. Establish screen direction: runaway multicolored faceted Prism Core flies away from field toward red-goal spectator stands; Jet chases it outward. Stadium field lies behind them, the stadium outer perimeter and unoccupied exterior service apron are farther ahead beyond the stands. Never switch the geometry. 0–4s fast aerial pursuit above stands, close tracking camera behind Jet, rain distorted by velocity, one ball only; Kiriya gains from behind. 4–7s close insert: Kiriya uses his FREE LEFT HAND to firmly grasp the actual strap/handle of Jet's cyan backpack, pivots and physically throws Jet BACK toward the field and away from the ball; NO racket contact with Jet. Jet's body reacts to inertia, slows under fail-safe descent jets, drifts downward, not a hard crash. Kiriya keeps his red paddle in right hand and continues outward toward the ball. 7–12s Kiriya overtakes the ball near upper stadium perimeter, plants his body against jet thrust, swings the red solid paddle once, strikes ball across its surface, successfully deflects it BACK toward the EMPTY playing field, away from all spectators. Show the ball's changed direction and Kiriya's opposite-direction recoil clearly in a single wide spatially coherent shot. His drive sputters from the energy overload; momentum launches Kiriya OUT over the far stadium rim to the UNOCUPIED exterior service apron, not into any audience. 12–16s cut to Jet descending gently inside stadium, his gaze tracks Kiriya beyond outer rim, desperate open mouth synchronized with Japanese shout 'キリヤァァ！！'; do not show Jet hitting ground. 16–20s emotionally powerful wide over-Jet-shoulder shot from behind him, Jet foreground, stadium rim ahead, Kiriya a small identifiable falling silhouette far outside stadium, beyond the rim, impacts distant empty exterior apron. A huge brilliant explosion occurs ONLY at this distant exterior spot, lightning-lit rain, physically coherent shockwave and source lighting; no explosion in the playing field or stands. 20–24s extreme close-up of Jet's wet amber eye with distant orange-white explosion physically reflected in the cornea, pupils tighten, anguish; hard cut to black. Emotion, precise striking and recoil, sense of airborne weight and momentum, purposeful high-speed camera with plausible perspective, sharp dynamic poses, follow-through, restrained hand-drawn motion smears, coherent lighting, storm rain and jet exhaust, no body distortion, no duplicate characters, no teleporting, no huddles, no random paddle greetings, no cutaway to a different stadium, no extra story. Preserve exact uniform and equipment colors, no titles/subtitles/text overlay, no music. Only natural storm, jet, ball impact and explosion audio and the one Japanese shout.
```



---


