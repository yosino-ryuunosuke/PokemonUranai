<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="ja">
<head>
	<meta charset="UTF-8">
	<title>ポケモン御三家抽選アプリ</title>
	
	<!-- Bootstrap CSS -->
	<jsp:include page="header.jsp" flush="true" />
</head>

<body class="bg-light">
	<main class="container min-vh-100 d-flex align-items-center py-5">
		<div class="row justify-content-center w-100 g-0">
			<div class="col-12 col-sm-8 col-md-6 col-lg-5">

				<div class="card border-0 shadow-sm rounded-4">
					<div class="card-body p-4 p-sm-5 text-center">
						<h1 class="h3 fw-bold mb-4">ポケモン御三家抽選アプリ</h1>
						
						<p class="text-muted mb-4">
							運命のパートナーを1匹選び出そう！
						</p>

						<!-- 遷移先（サーブレットのURLなど）に合わせて action を変更してください -->
						<form action="${pageContext.request.contextPath}/start" method="post">
							<button type="submit" class="btn btn-primary btn-lg w-100 fw-bold">
								抽選スタート
							</button>
						</form>

					</div>
				</div>

			</div>
		</div>
	</main>
</body>
</html>