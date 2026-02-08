R version 4.5.2 (2025-10-31 ucrt) -- "[Not] Part in a Rumble"
Copyright (C) 2025 The R Foundation for Statistical Computing
Platform: x86_64-w64-mingw32/x64

R is free software and comes with ABSOLUTELY NO WARRANTY.
You are welcome to redistribute it under certain conditions.
Type 'license()' or 'licence()' for distribution details.

R is a collaborative project with many contributors.
Type 'contributors()' for more information and
'citation()' on how to cite R or R packages in publications.

Type 'demo()' for some demos, 'help()' for on-line help, or
'help.start()' for an HTML browser interface to help.
Type 'q()' to quit R.

> install.packages("dplyr")
--- Please select a CRAN mirror for use in this session ---
trying URL 'https://cloud.r-project.org/bin/windows/contrib/4.5/dplyr_1.1.4.zip'
Content type 'application/zip' length 1592719 bytes (1.5 MB)
downloaded 1.5 MB

package ‘dplyr’ successfully unpacked and MD5 sums checked

The downloaded binary packages are in
        C:\Users\ACER\AppData\Local\Temp\RtmpYJR65b\downloaded_packages
> install.packages("ggplot2")
trying URL 'https://cloud.r-project.org/bin/windows/contrib/4.5/ggplot2_4.0.1.zip'
Content type 'application/zip' length 8478567 bytes (8.1 MB)
downloaded 8.1 MB

package ‘ggplot2’ successfully unpacked and MD5 sums checked

The downloaded binary packages are in
        C:\Users\ACER\AppData\Local\Temp\RtmpYJR65b\downloaded_packages
> library(dplyr)

Attaching package: ‘dplyr’

The following objects are masked from ‘package:stats’:

    filter, lag

The following objects are masked from ‘package:base’:

    intersect, setdiff, setequal, union

> library(ggplot2)
> flats <- read.csv("flats.csv", stringsAsFactors=FALSE, encoding="UTF-8")
> class(flats)
[1] "data.frame"
> str(flats)
'data.frame':   839 obs. of  4 variables:
 $ Місто         : chr  "Вінниця" "Вінниця" "Вінниця" "Вінниця" ...
 $ Кімнат        : int  3 3 2 2 3 1 3 3 1 6 ...
 $ Загальна_площа: chr  "120" "66" "66" "44" ...
 $ Ціна          : num  1875000 975000 1375000 637500 835000 ...
> ?read.csv
starting httpd help server ... done
> 
> flats <- read.csv("flats.csv", stringsAsFactors=FALSE, dec= ",")
> str(flats)
'data.frame':   839 obs. of  4 variables:
 $ Місто         : chr  "Вінниця" "Вінниця" "Вінниця" "Вінниця" ...
 $ Кімнат        : int  3 3 2 2 3 1 3 3 1 6 ...
 $ Загальна_площа: num  120 66 66 44 63 31 46 64 35 200 ...
 $ Ціна          : num  1875000 975000 1375000 637500 835000 ...
> summary(flats)
    Місто               Кімнат      Загальна_площа        Ціна         
 Length:839         Min.   :1.000   Min.   : 14.00   Min.   :   10200  
 Class :character   1st Qu.:1.000   1st Qu.: 43.75   1st Qu.:  537500  
 Mode  :character   Median :2.000   Median : 56.00   Median :  775000  
                    Mean   :2.045   Mean   : 64.07   Mean   : 1042710  
                    3rd Qu.:3.000   3rd Qu.: 75.00   3rd Qu.: 1200000  
                    Max.   :6.000   Max.   :222.60   Max.   :12250000  
> glimpse(flats)
Rows: 839
Columns: 4
$ Місто          <chr> "Вінниця", "Вінниця", "Вінниця", "Вінниця", "Вінниця", …
$ Кімнат         <int> 3, 3, 2, 2, 3, 1, 3, 3, 1, 6, 2, 1, 1, 2, 3, 3, 3, 2, 1…
$ Загальна_площа <dbl> 120.00, 66.00, 66.00, 44.00, 63.00, 31.00, 46.00, 64.00…
$ Ціна           <dbl> 1875000, 975000, 1375000, 637500, 835000, 562500, 11500…
> count(flats, Місто)
                 Місто   n
1     Івано-Франківськ  47
2              Вінниця 275
3      Дніпропетровськ  18
4            Запоріжжя  13
5  Києво-Святошинський  19
6                 Київ 186
7                Львів  16
8             Миколаїв  15
9                Одеса  43
10               Рівне  23
11           Тернопіль  93
12              Харків  14
13        Хмельницький  77
> flats %>% filter(Місто != "Києво-Святошинський") %>% filter(Кімнат == 3) %>% count(Місто) %>% arrange(desc(n))
              Місто  n
1           Вінниця 60
2              Київ 50
3         Тернопіль 24
4      Хмельницький 22
5  Івано-Франківськ 13
6             Одеса 11
7   Дніпропетровськ  8
8         Запоріжжя  8
9             Рівне  6
10         Миколаїв  5
11           Харків  3
12            Львів  2
> flats %>% filter(Кімнат == 2) %>% filter(Місто != "Києво-Святошинський") %>% count(Місто) %>% arrange(desc(n))
              Місто  n
1           Вінниця 93
2              Київ 67
3         Тернопіль 43
4      Хмельницький 28
5             Одеса 18
6  Івано-Франківськ 14
7             Рівне  8
8          Миколаїв  7
9            Харків  7
10  Дніпропетровськ  5
11            Львів  5
12        Запоріжжя  2
> flats %>% filter(Кімнат == 2) %>% filter(Місто != "Києво-Святошинський") %>% summarise(mean(Загальна_площа))
  mean(Загальна_площа)
1             60.81832
> flats %>% filter(Кімнат == 2) %>% filter(Місто != "Києво-Святошинський") %>% summarise(mean(Загальна_площа), sd(Загальна_площа))
  mean(Загальна_площа) sd(Загальна_площа)
1             60.81832           16.61458
> flats %>% filter(Кімнат == 1) %>% filter(Місто != "Києво-Святошинський") %>% group_by(Місто) %>% summarise(mean=median(Загальна_площа), sd=sd(Загальна_площа))
# A tibble: 12 × 3
   Місто             mean    sd
   <chr>            <dbl> <dbl>
 1 Івано-Франківськ  40.7  4.99
 2 Вінниця           40    7.67
 3 Дніпропетровськ   32   NA   
 4 Запоріжжя         36.4  9.05
 5 Київ              39    8.02
 6 Львів             43    6.27
 7 Миколаїв          37.5  6.36
 8 Одеса             39    5.02
 9 Рівне             35   13.1 
10 Тернопіль         43    8.08
11 Харків            18.5 10.5 
12 Хмельницький      42    6.67
> ggplot(flats, aes(x=Кімнат)) + geom_bar(fill="lightblue", col="grey") + ylab('Кількість')
> p <- ggplot(flats, aes(x=Загальна_площа)) + geom_bar(fill="lightblue", col="grey") + ylab('Кількість')
> з
Error: object 'з' not found
> p
> ggplot(flats, aes(x=Загальна_площа)) + geom_histogram(breaks=seq(0, 250, by = 50), fill="lightblue", col="grey") + ylab('Кількість')
> library(ggplot2)
> ggplot(flats, aes(x=Загальна_площа, y=Ціна)) +
+  geom_p
Error: unexpected end of input
> ggplot(flats, aes(x=Загальна_площа)) + geom_histogram(breaks=seq(0, 250, by = 50), fill="lightblue", col="grey") + ylab('Кількість')
> library(ggplot2) ggplot(flats, aes(x=Загальна_площа, y=Ціна)) + geom_point()
Error: unexpected symbol in "library(ggplot2) ggplot"
> ggplot(flats, aes(x=Загальна_площа, y=Ціна)) + geom_point()
> save.image("C:\\Users\\ACER\\Desktop\\R\\лаба1")
> 
