# Shared pieces of the Korean function manual. See build_manual.R.
SECTIONS <- list(
  prep = c("자료 준비", "생존 결과를 정의하고, 자료 모양을 바꾸고, 결측을 대체하고, 내장 임상자료를 찾아 쓰는 함수"),
  tst  = c("가설검정", "검정 결과와 함께 요약, 효과크기, 가정 확인까지 한 번에 냅니다"),
  fit  = c("모형 적합", "모형을 추정하는 함수. 여기서 나온 결과를 표, 그림, 점검 함수에 넣습니다"),
  chk  = c("점검과 예측", "모형의 가정 확인, 모형 비교, 예측, 결과를 문장으로 설명"),
  tab  = c("표", "결과는 데이터프레임이고, 화면에는 정리된 형식으로 나옵니다"),
  plt  = c("그림", "결과를 출력하면 그려지고, save_figure()로 저장합니다"),
  pow  = c("표본수", "59가지 연구설계의 표본수, 검정력, 정밀도"),
  out  = c("저장과 설정", "모든 표와 그림 모으기, HTML·Excel·Word·CSV·그림 파일 저장, 그림 모양 설정"))
TAGS <- c(dsc = "기술통계", cmp = "평균·순위", cat = "범주형", reg = "회귀", sur = "생존", lon = "반복측정", mis = "결측", pow = "표본수")
# Objects that examples build on: name = list(code, needs)
SETUP <- list(
  a = list('a <- fit_anova(change ~ arm * sex, trial)'),
  a1 = list('a1 <- fit_anova(change ~ arm, trial)'),
  m = list('m <- fit_lm(sbp1 ~ arm + sbp0 + age + sex, trial)'),
  g = list('g <- fit_logistic(response ~ arm + age + stage, trial, event = "Yes")'),
  km = list('km <- fit_km(Surv(time, status) ~ arm, trial)'),
  cx = list('cx <- fit_cox(Surv(time, status) ~ arm + age + stage, trial)'),
  cif = list('cif <- fit_cif(Surv(time, outcome) ~ arm, trial)'),
  cd = list('cd <- compare_dists(Surv(time, status) ~ 1, trial)'),
  l = list('l <- fit_lmm(score ~ arm * visit + (1 | id), trial_long)'),
  imp = list('imp <- impute(trial, c("sbp1", "arm", "sbp0", "bmi", "crp", "smoker"),\n              m = 10, maxit = 5, seed = 1)'),
  tt = list('tt <- test_t(change ~ arm, trial, groups = c("High", "Placebo"))'))
# Default descriptions of common arguments
ARG <- list(
  formula = "`결과 ~ 변수` 형식의 모형식", data = "자료 (데이터프레임)", conf.level = "신뢰수준", vars = "변수 이름. `c(\"age\", \"bmi\")` 또는 `~ age + bmi`", by = "군 변수 이름",
  fit = "적합한 모형", km = "`fit_km()` 결과", cif = "`fit_cif()` 결과", times = "추정할 시점", digits = "소수점 아래 자릿수", labels = "변수 이름을 바꿀 라벨. `c(age = \"나이\")` 형식", xlab = "가로축 제목", ylab = "세로축 제목", title = "제목",
  legend.title = "범례 제목", conf.int = "신뢰대를 그릴지 여부", event = "사건으로 볼 값. 생략하면 두 번째 수준", adjust = "다중비교 보정. `p.adjust()`의 방법", id = "대상자(군집) 식별자 열 이름", at = "다른 변수의 값을 정하는 목록. `list(age = 60)`. 생략하면 중앙값 또는 기준범주",
  seed = "난수 시드. 함수가 끝나면 원래 난수 상태로 돌아갑니다", alpha = "유의수준", imp = "`impute()` 결과", file = "파일 이름", groups = "비교할 두 군. 첫째에서 둘째를 뺍니다. 세 군 이상인 변수에 필요", xlim = "그릴 마지막 시점")
FN <- list()
fn <- function(name, sec, grp, tags, title, desc = NULL, args = list(), result = NULL, note = NULL, need = NULL, ex, key = "", fig = NULL, max = NULL)
  FN[[length(FN) + 1]] <<- list(name = name, sec = sec, grp = grp, tags = strsplit(tags, " ")[[1]], title = title, desc = desc, args = args, result = result, note = note, need = need, ex = ex, key = key, fig = fig, max = max)
