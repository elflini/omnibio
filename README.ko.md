# omnibio

Jin Hyun Nam (Bio-Health Big Data Lab) · [English](https://elflini.github.io/omnibio/)

BioStatLab 앱의 분석을 R 명령어로 실행하는 패키지입니다. 기술통계와 t 검정부터 회귀, 생존분석, 반복측정, 다중대체, 표본수 계산까지 같은 문법으로 표, 그림, 해석을 얻습니다. 검정과 모형을 모두 자체 함수로 계산하므로 다른 패키지를 설치하지 않아도 됩니다.

![예시 그림](man/figures/README-overview.png)

## 설치

R 4.1 이상이면 되고, 함께 설치할 패키지와 Rtools가 필요 없습니다.

### Windows (R 4.3 이상)

```r
install.packages("https://elflini.github.io/omnibio/downloads/omnibio_1.1.0.zip",
                 repos = NULL, type = "win.binary")
```

zip을 직접 내려받았다면 **압축을 풀지 말고** `install.packages(file.choose(), repos = NULL, type = "win.binary")`로 파일을 고릅니다. zip이 설치되지 않으면 아래 tar.gz를 쓰십시오.

### macOS, Linux, 그 밖의 R 버전

```r
install.packages("https://elflini.github.io/omnibio/downloads/omnibio_1.1.0.tar.gz",
                 repos = NULL, type = "source")
```

### GitHub에서 바로 설치

```r
install.packages("remotes")
remotes::install_github("elflini/omnibio")
```

## 5분 사용법

```r
library(omnibio)

# 1. 대상자 특성과 군 간 비교
tab_one(trial, c("age", "sex", "stage"), by = "arm")
tt <- test_t(change ~ arm, trial, groups = c("High", "Placebo"))
tt
interpret(tt)                  # 가설, 판정, 해석
plot_rejection(tt)             # 기각역

# 2. 회귀모형
g <- fit_logistic(response ~ arm + age + stage, trial, event = "Yes")
tab_model(g); plot_forest(g); explain_model(g)

# 3. 생존분석
km <- fit_km(Surv(time, status) ~ arm, trial)
plot_km(km, median = TRUE)
fit_cox(Surv(time, status) ~ arm + age, trial)

# 4. 저장
export_xlsx("Table 1" = tab_one(trial, by = "arm"), "Model" = tab_model(g), file = "results.xlsx")
bio_report(tt, g, km, file = "report.html")
```

[**함수 매뉴얼**](https://elflini.github.io/omnibio/manual/omnibio-functions.html)에 모든 함수의 인자, 예제, 실행 결과가 있습니다. R에서는 `omnibio_manual()`로 엽니다.

## 다루는 분석

| 영역 | 내용 |
|---|---|
| 기술통계 | Table 1, 빈도표, 교차표, 상관행렬, 분포와 이변량 그림 |
| 평균·순위 | t 검정, Wilcoxon, 일원·다원 분산분석, Welch, 공분산분석, Kruskal-Wallis, 사후검정, 단순효과 |
| 범주형 | 위험차·위험비·오즈비, 카이제곱, Fisher, McNemar, 진단정확도, ROC |
| 회귀 | 선형, 다항, 로지스틱, 포아송, 음이항, 감마, 역가우스, 진단과 모형 비교 |
| 생존 | Kaplan-Meier, 로그순위, RMST, Cox(층화, 재발사건, 시간의존 효과, frailty), 모수, AFT, 누적발생률, Gray, Fine-Gray |
| 반복측정 | 반복측정 분산분석, 선형혼합모형, 로지스틱·포아송 혼합모형, GEE |
| 결측 | 결측 패턴, 연쇄방정식 다중대체, Rubin 결합 |
| 표본수 | 59가지 설계의 표본수, 검정력, 정밀도 |
| 해석과 저장 | 한국어·영어 가설과 해석, 기각역 그림, Excel, Word, CSV, HTML 보고서 |

## 검증

기존 R 패키지와 96개 항목을 대조하고, 무작위로 만든 자료에서 42개 항목을 다시 비교해 모두 허용오차 안에서 일치했습니다. 다중대체와 혼합모형 등은 신뢰구간의 포함확률을 시뮬레이션으로 확인했습니다. 결과는 [validation/README.md](validation/README.md)에 있습니다.

## 알아둘 점

- 임상자료 141종과 항암 임상시험 생존곡선 304개가 들어 있습니다. `ACTG175`처럼 이름으로 바로 쓰고, `data_catalog("melanoma")`로 찾고, `data_info("ACTG175")`로 설명을 봅니다. `trial`, `trial_long`, `relapse`는 모의 자료입니다.
- 자료는 원래의 라이선스를 유지합니다. `data_sources()`와 [LICENSE](LICENSE)에서 확인하고, 연구에 쓰면 해당 임상시험 논문을 인용하십시오.
- Kaplan-Meier 신뢰구간의 기본값은 log 변환입니다. omnisurv의 기본값(log-log)과 다릅니다.
- 혼합모형은 군집 변수 하나에 무작위 절편, 또는 무작위 절편과 기울기까지 지원합니다. 더 복잡한 구조에는 lme4를 쓰십시오.
- 부호순위 검정의 위치 추정값은 차이가 0인 쌍도 포함하므로 `wilcox.test()`와 조금 다를 수 있습니다.
- 한글 라벨이 있는 그림은 `ob_theme(family = "Malgun Gothic")`처럼 한글 글꼴을 지정하십시오.
- omnisurv, omnimeta와 이름이 같은 함수가 있습니다. 함께 쓸 때는 `omnibio::fit_km()`처럼 적습니다.

## 라이선스

코드는 GPL (>= 3)입니다. 임상자료는 각각 원래의 라이선스를 따르며 [LICENSE](LICENSE)에 정리했습니다.
