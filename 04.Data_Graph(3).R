# 1. Gender 도수분포표
table(X04_2025STB_survey$Gender)

# 2. Gender 상대도수분포표
prop.table(table(X04_2025STB_survey$Gender))

# 3. Gender x Grade 교차분할표
table(X04_2025STB_survey$Gender, X04_2025STB_survey$Grade)

# 4. Nationality 막대그래프
barplot(table(X04_2025STB_survey$Nationality), 
        col = "skyblue", main = "국적 분포", ylab = "빈도")

# 5. Residential area 막대그래프
barplot(table(X04_2025STB_survey$`residential area`), 
        col = "lightgreen", 
        main = "거주지 분포", 
        xlab = "빈도",
        horiz = TRUE)   # 横向

# 6. Gender x Grade 교차분할표 그래프
barplot(table(X04_2025STB_survey$Gender, X04_2025STB_survey$Grade), 
        beside = TRUE, legend = TRUE,
        main = "성별과 학년의 교차분포")

# 7. Grade 파이차트
pie(table(X04_2025STB_survey$Grade),
    main = "학년 분포",
    col = rainbow(length(unique(X04_2025STB_survey$Grade))))

# 8. Age 히스토그램
hist(X04_2025STB_survey$Age, col = "orange", 
     main = "나이 분포", xlab = "Age")

# 9. Grade별 Age 박스플롯
boxplot(Age ~ Grade, data = X04_2025STB_survey,
        col = "pink", main = "학년별 나이 분포")

# 10. 산점도 (Grade x Age)
plot(X04_2025STB_survey$Grade, X04_2025STB_survey$Age,
     xlab = "Grade", ylab = "Age",
     main = "학년과 나이의 산점도", pch = 19, col = "blue")
