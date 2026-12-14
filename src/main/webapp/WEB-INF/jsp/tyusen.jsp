<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ポケモン御三家 ランダム抽選ツール</title>
</head>
<body>
	<div class="container">
    <header>
      <h1>🔴 ポケモン御三家 ランダム抽選ツール</h1>
      <p>タイプとタイトルのみで絞り込める御三家専用の抽選ジェネレーター</p>
    </header>

    <section class="panel">
      <!-- タイプ絞り込み -->
      <div class="control-group">
        <span class="control-label">1. タイプで絞り込み（複数選択可）</span>
        <div class="type-buttons" id="typeButtons">
          <button type="button" class="type-btn active" data-type="grass">🌿 くさ</button>
          <button type="button" class="type-btn active" data-type="fire">🔥 ほのお</button>
          <button type="button" class="type-btn active" data-type="water">💧 みず</button>
        </div>
      </div>

      <!-- タイトル・抽選数絞り込み -->
      <div class="control-group grid-row">
        <div>
          <label class="control-label" for="titleSelect">2. タイトルで絞り込み</label>
          <select id="titleSelect">
            <option value="all">すべてのタイトル（全27種）</option>
            <option value="rgbp">赤・緑・青・ピカチュウ（カントー）</option>
            <option value="gsc">金・銀・クリスタル（ジョウト）</option>
            <option value="rse">ルビー・サファイア・エメラルド（ホウエン）</option>
            <option value="dppt">ダイヤモンド・パール・プラチナ（シンオウ）</option>
            <option value="bw">ブラック・ホワイト（イッシュ）</option>
            <option value="xy">X・Y（カロス）</option>
            <option value="sm">サン・ムーン / USUM（アローラ）</option>
            <option value="swsh">ソード・シールド（ガラル）</option>
            <option value="la">LEGENDS アルセウス（ヒスイ）</option>
            <option value="sv">スカーレット・バイオレット（パルデア）</option>
            <option value="za">LEGENDS Z-A（ミアレシティ）</option>
          </select>
        </div>

        <div>
          <label class="control-label" for="countSelect">3. 抽選オプション</label>
          <div class="sub-options">
            <select id="countSelect">
              <option value="1" selected>1匹抽選</option>
              <option value="3">3匹抽選</option>
              <option value="6">6匹抽選</option>
            </select>
            <label class="checkbox-label">
              <input type="checkbox" id="allowDup" />
              重複あり
            </label>
          </div>
        </div>
        
        <form action="/WEB-INF/jsp/tyusen.jsp" method="post">
			<button type="submit" class="btn btn-primary btn-lg w-100 fw-bold">
				抽選スタート
			</button>
		</form>
      </div>
	  </section>

    <!-- 抽選結果 -->
    <section class="panel" id="resultPanel" style="display: none;">
      <div class="result-header">
        <h2>✨ 抽選結果</h2>
      </div>
      <div class="result-grid" id="resultGrid"></div>
    </section>
	
</body>
</html>