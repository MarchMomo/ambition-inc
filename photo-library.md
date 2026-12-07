# 真实商品图 / 照片库准备清单

## 结论

**要维护一个照片库，但第一版不需要很大。**

## 当前主原型已接入

- MacBook Pro 14（Unsplash 示意图）
- 小米 SU7（Wikimedia Commons，CC0）
- Leica Q3（Wikimedia Commons，CC BY-SA 4.0）

文件在 `assets/products/`，字段是 `photo` / `photoFocus` / `photoCredit`。没有照片的目标继续用矢量插画。

来源、许可和署名见 [`assets/products/README.md`](assets/products/README.md) 与 [`assets/products/products.json`](assets/products/products.json)。

- 先做 **10–20 个种子商品**，覆盖用户最常写的目标：MacBook、iPhone、相机、车、耳机、旅行。
- 每个商品 **1–2 张图** 就够。
- 用户自定义的目标：**上传照片**，或者回退到现在的矢量插画。
- 不要在运行时去搜索引擎抓图。版权、画质、裁切、稳定性都不可控。

---

## 三种图片来源

| 来源 | 适合 | 注意 |
| --- | --- | --- |
| 品牌官方 / 新闻资料包 | 具体型号，质感最好 | 很多只授权编辑用途，商用要确认 |
| 电商联盟 / 商品 API | 大规模商品、 affiliate | 按平台条款使用，图片不能脱离商品链接乱用 |
| 正版图库 / CC0 / 自有拍摄 | 早期原型、通用品类 | 核对 license，保留来源和作者 |
| 用户上传 | 自定义目标、真实拥有物 | 需要审核、隐私和存储方案 |

**不要**：直接热链电商详情页图片、小红书/微博图片、Google 图片搜索结果。

---

## 图片规格

### 全幅照片（推荐先用这个）

- 3:2 或 4:3，长边 ≥ 1600px
- 产品在画面中下部，上方留出空间，方便显形线穿过
- 背景干净，不要有文字、水印、杂乱人物
- sRGB，导出 WebP + JPEG 回退
- 单张压到 150–300KB；移动端再加 800px 宽的小图

### 去底商品图（进阶）

- 透明背景 PNG/WebP，长边 ≥ 2000px
- 产品居中、边缘干净，带一点自然阴影
- 适合放在品牌色/纸纹背景上，显形边界最干净
- 需要抠图，成本更高，但视觉最可控

> 建议第一版先用“全幅照片 + 灰度到彩色显形”，验证效果后再决定是否做去底图。

---

## 一个商品需要哪些字段

```json
{
  "id": "macbook-pro-14",
  "title": "MacBook Pro 14",
  "category": "电脑",
  "image": "assets/products/macbook-pro-14.webp",
  "image_small": "assets/products/macbook-pro-14-800.webp",
  "cutout": null,
  "focal": "50% 46%",
  "dominant_color": "#2846FF",
  "source": "品牌官方新闻资料包 / 或 Unsplash",
  "source_url": "",
  "license": "partner / editorial / unsplash",
  "credit": "Photo: ...",
  "updated_at": "2026-12-05",
  "alt": "银色 MacBook Pro 14 放在桌面上"
}
```

- `focal` 决定 `object-position`，避免每张图裁切后产品跑出画面。
- `dominant_color` 用于进度条、显形线和卡片强调色。
- `license` / `source` 必须能追溯；没有来源的图不要进库。
- 自定义目标没有匹配图时，回退到矢量插画或用户上传。

---

## 三种显形方式

### A. 全幅照片：灰度 → 彩色（最省事，推荐先做）

- 上层：原图，按进度从下往上裁切显示
- 下层：同图灰度 + 压暗
- 分界线：一条品牌色细线
- 效果像“照片正在显影”，适合车、电脑、相机、旅行

### B. 去底商品：品牌色背景 + 商品显形

- 商品是透明 PNG
- 背景是品牌色/纸纹
- 按进度给商品上色或从下往上揭示
- 最干净，但需要抠图

### C. 照片 + 物理遮罩

- 用纸张、布料、液体之类的遮罩从下往上揭开
- 更适合做活动/分享卡，不适合日常列表

---

## 接入主原型的三种工程方式

### 1. 单文件 HTML（已验证效果，不适合多图）

- 把 1–3 张图压到 50–80KB，转 base64 嵌入
- 优点：还是一个文件，微信/电脑都能直接打开
- 缺点：商品多了文件会很大；不适合长期

### 2. `assets/` 文件夹 + manifest（当前主原型采用）

```text
ambition-inc/
  index.html
  products.json
  assets/
    products/
      macbook-pro-14.webp
      xiaomi-su7.webp
      leica-q3.webp
```

- 发测试时打包成 zip 或部署成链接
- 分享卡导出需要图片同源，避免 Canvas 被污染

### 3. CDN / 对象存储（生产）

- 上传原图，自动生成多尺寸 WebP/AVIF
- manifest 里存 CDN 地址
- 需要处理 CORS，否则分享卡 canvas 无法导出

---

## 版权与合规

- 品牌官方图：确认是否允许商用/再分发；不要默认“网上能搜到就能用”。
- 电商图：按联盟/平台条款使用，通常要求附带商品链接。
- 图库：保留 license、作者、来源 URL。
- 用户上传：需要用户授权、内容审核、删除机制和存储成本。
- 含人物/隐私的图片：额外注意肖像权和隐私。

---

## 最小启动清单

先准备这 6 个，足够验证效果：

1. MacBook Pro 14
2. iPhone / 小米手机
3. 一台相机（Leica / Sony / Fuji）
4. 一辆车（轿车/SUV 各一张）
5. 一台耳机 / 音箱
6. 一次旅行（可以先用风景图）

每个先给 **1 张全幅照片 + 来源/授权 + 焦点位置**。  
如果效果对，再扩到 20 个、再做去底图和 CDN。

---

## 你可以直接发我的东西

- 3–6 张图（原图或链接）
- 每张图的来源/授权说明
- 商品名、型号、主色
- 你希望产品在画面中的位置（居中/偏右/偏下）

主原型现在已经支持：

- `photo` 优先
- 没有照片回退到矢量
- 分享卡 canvas 同步使用照片
- 保留现在的 42% 显形逻辑

下一步是替换/扩充照片：你可以继续发新图，我按同一套 `photo` / `photoFocus` / `photoCredit` 字段接入。

---

## 相关文件

- 照片显形 demo：`photo-demo.html`
- 主原型：`index.html`
- 产品说明：`README.md`
