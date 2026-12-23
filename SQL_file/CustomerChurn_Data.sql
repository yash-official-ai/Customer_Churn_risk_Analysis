use churndata;

-- 1 Total number of active vs churned customers (by SubscriptionType). 
select SubscriptionType,
       count(case when IsChurned = 0 then 1 end ) as ActiveCustomer ,
       count(case when IsChurned =  1 then 1 end ) as ChuredCustomer
from customersubscriptions
group by SubscriptionType ;

-- OutPut
+------------------+----------------+----------------+
| SubscriptionType | ActiveCustomer | ChuredCustomer |
+------------------+----------------+----------------+
| Basic            |            294 |            147 |
| Standard         |            264 |            102 |
| Premium          |            166 |             27 |
+------------------+----------------+----------------+
3 rows in set (0.00 sec)


-- 2 Average FeedbackScore by SubscriptionType and Gender. 

select SubscriptionType,
       Gender,
       round(avg(FeedbackScore),2) as Average_FeedbackScore
from customersubscriptions
group by SubscriptionType,Gender
order by SubscriptionType asc;

-- OutPut
+------------------+--------+-----------------------+
| SubscriptionType | Gender | Average_FeedbackScore |
+------------------+--------+-----------------------+
| Basic            | Female |                  3.39 |
| Basic            | Male   |                  3.23 |
| Premium          | Female |                  3.73 |
| Premium          | Male   |                  3.52 |
| Standard         | Female |                  3.63 |
| Standard         | Male   |                  3.36 |
+------------------+--------+-----------------------+
6 rows in set (0.00 sec)


-- 3  List customers who attended < 5 sessions AND gave feedback < 5.
select * from 
customersubscriptions where TotalSessions < 5 and FeedbackScore < 5;

-- OutPut
+------------+-----------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+
| CustomerID | Name            | Age  | Gender | SubscriptionType | SubscriptionDate | LastLoginDate | TotalSessions | FeedbackScore | IsChurned |
+------------+-----------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+
|          1 | Aarav Chauhan   |   32 | Male   | Basic            | 2026-07-13       | 2026-09-12    |             4 |             1 |         1 |
|          7 | Riya Chauhan    |   27 | Female | Basic            | 2026-10-13       | 2026-10-27    |             1 |             3 |         0 |
|         13 | Darshan Vyas    |   27 | Male   | Basic            | 2026-10-19       | 2026-11-09    |             1 |             4 |         0 |
|         18 | Sagar Zala      |   27 | Male   | Standard         | 2026-12-08       | 2026-12-11    |             1 |             4 |         0 |
|         27 | Meet Thakkar    |   18 | Male   | Basic            | 2026-06-05       | 2026-07-05    |             2 |             1 |         1 |
|         32 | Darshan Jadeja  |   19 | Male   | Basic            | 2026-11-11       | 2026-11-17    |             1 |             3 |         0 |
|         40 | Divya Parmar    |   47 | Female | Basic            | 2026-11-07       | 2026-11-19    |             1 |             3 |         0 |
|         44 | Anjali Menon    |   46 | Female | Standard         | 2026-11-11       | 2026-11-18    |             2 |             4 |         0 |
|         49 | Khushi Desai    |   18 | Female | Standard         | 2026-12-15       | 2026-12-15    |             1 |             3 |         0 |
|         74 | Sneha Modi      |   24 | Female | Basic            | 2026-07-01       | 2026-07-13    |             2 |             2 |         1 |
|         77 | Anjali Solanki  |   43 | Female | Standard         | 2026-09-26       | 2026-10-11    |             3 |             4 |         1 |
|         78 | Kinjal Kaur     |   42 | Female | Basic            | 2026-09-28       | 2026-10-16    |             1 |             3 |         1 |
|         89 | Pooja Patel     |   44 | Female | Basic            | 2025-06-12       | 2025-06-26    |             1 |             1 |         1 |
|         92 | Nikhil Singh    |   31 | Male   | Basic            | 2026-06-04       | 2026-06-11    |             1 |             1 |         1 |
|        100 | Jay Sheth       |   36 | Male   | Basic            | 2026-11-30       | 2026-12-05    |             1 |             2 |         0 |
|        106 | Smit Sharma     |   25 | Male   | Premium          | 2026-10-24       | 2026-10-26    |             1 |             4 |         0 |
|        125 | Zoya Reddy      |   27 | Female | Basic            | 2026-05-01       | 2026-05-29    |             2 |             1 |         1 |
|        131 | Sneha Agarwal   |   28 | Female | Premium          | 2026-09-03       | 2026-09-13    |             3 |             3 |         1 |
|        132 | Darshan Trivedi |   39 | Male   | Basic            | 2026-11-09       | 2026-12-06    |             3 |             4 |         0 |
|        139 | Ritu Menon      |   34 | Female | Basic            | 2026-10-11       | 2026-10-24    |             1 |             3 |         0 |
|        141 | Manav Dholakia  |   20 | Male   | Standard         | 2026-11-29       | 2026-12-09    |             3 |             4 |         0 |
|        152 | Darshan Menon   |   31 | Male   | Premium          | 2026-09-25       | 2026-10-08    |             4 |             1 |         1 |
|        175 | Payal Desai     |   22 | Female | Basic            | 2026-10-28       | 2026-11-14    |             1 |             3 |         0 |
|        184 | Riya Jadeja     |   31 | Female | Basic            | 2026-10-03       | 2026-10-14    |             1 |             2 |         1 |
|        220 | Arjun Sheth     |   30 | Male   | Basic            | 2026-11-28       | 2026-12-04    |             1 |             4 |         0 |
|        268 | Dev Sheth       |   26 | Male   | Standard         | 2026-12-06       | 2026-12-15    |             1 |             4 |         0 |
|        281 | Sneha Ansari    |   18 | Female | Standard         | 2026-06-08       | 2026-06-29    |             4 |             2 |         1 |
|        293 | Sneha Chauhan   |   39 | Female | Basic            | 2026-11-12       | 2026-11-22    |             1 |             4 |         0 |
|        316 | Jay Zala        |   31 | Male   | Basic            | 2026-12-12       | 2026-12-12    |             1 |             1 |         0 |
|        335 | Hetal Modi      |   33 | Female | Basic            | 2026-09-09       | 2026-10-02    |             3 |             2 |         1 |
|        346 | Foram Patel     |   39 | Female | Basic            | 2026-11-01       | 2026-11-11    |             1 |             4 |         0 |
|        348 | Janvi Jadeja    |   37 | Female | Premium          | 2025-06-07       | 2025-06-15    |             3 |             1 |         1 |
|        355 | Darshan Kaur    |   36 | Male   | Basic            | 2026-09-02       | 2026-09-13    |             1 |             2 |         1 |
|        358 | Urvi Singh      |   41 | Female | Basic            | 2026-11-02       | 2026-12-03    |             4 |             4 |         0 |
|        370 | Janvi Sharma    |   36 | Female | Basic            | 2026-11-10       | 2026-12-03    |             3 |             4 |         0 |
|        378 | Urvi Bhatt      |   26 | Female | Standard         | 2026-11-29       | 2026-12-11    |             3 |             4 |         0 |
|        386 | Parth Verma     |   57 | Male   | Standard         | 2026-10-01       | 2026-10-08    |             2 |             3 |         1 |
|        416 | Nikhil Pandya   |   49 | Male   | Premium          | 2026-12-01       | 2026-12-05    |             1 |             2 |         0 |
|        418 | Meera Vora      |   35 | Female | Standard         | 2026-12-14       | 2026-12-15    |             1 |             2 |         0 |
|        419 | Simran Singh    |   55 | Female | Basic            | 2026-07-20       | 2026-08-28    |             3 |             4 |         1 |
|        432 | Zoya Reddy      |   37 | Female | Basic            | 2026-11-21       | 2026-11-24    |             1 |             4 |         0 |
|        438 | Vishal Jadeja   |   22 | Male   | Standard         | 2026-07-17       | 2026-08-01    |             3 |             1 |         1 |
|        439 | Nidhi Khan      |   41 | Female | Basic            | 2026-09-27       | 2026-10-07    |             1 |             2 |         1 |
|        442 | Hetal Sharma    |   40 | Female | Basic            | 2026-09-14       | 2026-09-29    |             2 |             1 |         1 |
|        461 | Tanvi Bhatt     |   46 | Female | Basic            | 2026-06-20       | 2026-06-27    |             1 |             1 |         1 |
|        469 | Rohan Vora      |   25 | Male   | Basic            | 2025-02-06       | 2025-02-13    |             1 |             1 |         1 |
|        477 | Nidhi Khan      |   34 | Female | Basic            | 2026-12-01       | 2026-12-15    |             2 |             4 |         0 |
|        537 | Kunal Kotak     |   28 | Male   | Standard         | 2026-06-21       | 2026-07-07    |             3 |             2 |         1 |
|        549 | Rahul Solanki   |   23 | Male   | Basic            | 2026-09-12       | 2026-10-06    |             2 |             3 |         1 |
|        578 | Nisha Thakkar   |   44 | Female | Standard         | 2026-10-24       | 2026-11-01    |             2 |             4 |         0 |
|        580 | Komal Khan      |   30 | Female | Basic            | 2025-06-02       | 2025-06-24    |             2 |             2 |         1 |
|        589 | Khushi Menon    |   29 | Female | Basic            | 2026-11-23       | 2026-11-24    |             1 |             2 |         0 |
|        610 | Kavya Sheth     |   27 | Female | Basic            | 2026-09-17       | 2026-10-09    |             3 |             3 |         1 |
|        612 | Janvi Menon     |   24 | Female | Basic            | 2025-10-29       | 2025-11-23    |             3 |             2 |         1 |
|        617 | Bhavin Dholakia |   32 | Male   | Basic            | 2026-11-08       | 2026-12-06    |             4 |             3 |         0 |
|        621 | Komal Sharma    |   31 | Female | Standard         | 2026-11-23       | 2026-11-30    |             2 |             4 |         0 |
|        623 | Rahul Sharma    |   18 | Male   | Basic            | 2025-10-18       | 2025-11-11    |             1 |             1 |         1 |
|        644 | Foram Gohil     |   32 | Female | Basic            | 2026-10-18       | 2026-11-04    |             2 |             4 |         0 |
|        647 | Mitul Nair      |   31 | Male   | Standard         | 2026-12-03       | 2026-12-10    |             1 |             3 |         0 |
|        659 | Sahil Dave      |   34 | Male   | Basic            | 2026-11-17       | 2026-11-26    |             1 |             4 |         0 |
|        668 | Vishal Nair     |   36 | Male   | Standard         | 2026-10-05       | 2026-10-15    |             3 |             2 |         1 |
|        690 | Krisha Desai    |   34 | Female | Standard         | 2026-10-06       | 2026-10-13    |             2 |             1 |         1 |
|        691 | Kinjal Reddy    |   38 | Female | Basic            | 2026-12-03       | 2026-12-14    |             1 |             2 |         0 |
|        728 | Mansi Pandya    |   41 | Female | Basic            | 2026-09-08       | 2026-09-30    |             1 |             1 |         1 |
|        729 | Nirav Modi      |   20 | Male   | Basic            | 2026-10-25       | 2026-10-27    |             1 |             3 |         0 |
|        746 | Sagar Jadeja    |   40 | Male   | Standard         | 2026-10-04       | 2026-10-11    |             2 |             1 |         1 |
|        761 | Hardik Dholakia |   23 | Male   | Basic            | 2026-11-29       | 2026-12-02    |             1 |             4 |         0 |
|        774 | Dhruv Rathod    |   39 | Male   | Basic            | 2026-09-11       | 2026-10-09    |             2 |             2 |         1 |
|        781 | Kunal Kotak     |   20 | Male   | Standard         | 2026-11-26       | 2026-12-11    |             3 |             2 |         0 |
|        787 | Aarav Khan      |   38 | Male   | Basic            | 2026-05-31       | 2026-06-23    |             2 |             1 |         1 |
|        796 | Neha Kotak      |   18 | Female | Standard         | 2026-11-08       | 2026-11-17    |             3 |             2 |         0 |
|        803 | Sahil Modi      |   28 | Male   | Standard         | 2026-11-20       | 2026-11-24    |             1 |             4 |         0 |
|        819 | Harsh Modi      |   44 | Male   | Basic            | 2025-11-30       | 2026-01-05    |             3 |             1 |         1 |
|        834 | Urvi Nair       |   20 | Female | Basic            | 2026-10-16       | 2026-11-11    |             2 |             3 |         0 |
|        838 | Kinjal Singh    |   31 | Female | Basic            | 2026-11-28       | 2026-12-14    |             2 |             4 |         0 |
|        845 | Simran Sharma   |   25 | Female | Premium          | 2026-11-07       | 2026-11-07    |             1 |             4 |         0 |
|        846 | Urvi Sharma     |   25 | Female | Basic            | 2026-11-23       | 2026-11-23    |             1 |             4 |         0 |
|        849 | Divya Zala      |   32 | Female | Basic            | 2025-12-18       | 2025-12-29    |             1 |             3 |         1 |
|        856 | Ritu Rathod     |   43 | Female | Basic            | 2026-07-22       | 2026-08-23    |             2 |             3 |         1 |
|        880 | Harsh Nair      |   24 | Male   | Basic            | 2026-11-12       | 2026-12-12    |             2 |             4 |         0 |
|        899 | Arjun Rathod    |   19 | Male   | Basic            | 2026-11-14       | 2026-12-14    |             2 |             1 |         0 |
|        915 | Jay Thakkar     |   48 | Male   | Standard         | 2026-11-24       | 2026-11-24    |             1 |             4 |         0 |
|        923 | Nirav Bhatt     |   30 | Male   | Basic            | 2026-10-04       | 2026-10-23    |             3 |             3 |         0 |
|        931 | Sahil Kaur      |   51 | Male   | Standard         | 2026-11-06       | 2026-11-12    |             1 |             3 |         0 |
|        935 | Meera Verma     |   20 | Female | Standard         | 2026-11-13       | 2026-11-21    |             2 |             4 |         0 |
|        937 | Mansi Jadeja    |   41 | Female | Basic            | 2025-09-23       | 2025-11-13    |             4 |             2 |         1 |
|        967 | Aditi Gohil     |   31 | Female | Standard         | 2026-11-05       | 2026-11-13    |             1 |             4 |         0 |
|        988 | Zoya Sheth      |   33 | Female | Basic            | 2026-10-11       | 2026-10-31    |             2 |             4 |         0 |
|        990 | Manav Mehta     |   25 | Male   | Basic            | 2026-11-08       | 2026-11-28    |             2 |             4 |         0 |
|        991 | Rahul Rathod    |   31 | Male   | Basic            | 2025-04-25       | 2025-05-15    |             3 |             3 |         1 |
+------------+-----------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+
90 rows in set (0.00 sec)





-- 4 Identify customers who haven’t logged in for the past 60 days. 
select * from customersubscriptions
where LastLoginDate <  date_sub(curdate() , interval 60 day);

-- OutPut
+------------+-----------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+
| CustomerID | Name            | Age  | Gender | SubscriptionType | SubscriptionDate | LastLoginDate | TotalSessions | FeedbackScore | IsChurned |
+------------+-----------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+
|          1 | Aarav Chauhan   |   32 | Male   | Basic            | 2026-07-13       | 2026-09-12    |             4 |             1 |         1 |
|          3 | Komal Shah      |   32 | Female | Basic            | 2025-10-12       | 2026-04-09    |            15 |             2 |         1 |
|         17 | Hardik Zala     |   32 | Male   | Standard         | 2026-07-17       | 2026-09-29    |            26 |             2 |         1 |
|         20 | Jay Desai       |   34 | Male   | Premium          | 2025-12-05       | 2026-04-12    |            46 |             2 |         1 |
|         21 | Chirag Thakkar  |   32 | Male   | Basic            | 2025-04-07       | 2026-06-29    |            52 |             2 |         1 |
|         27 | Meet Thakkar    |   18 | Male   | Basic            | 2026-06-05       | 2026-07-05    |             2 |             1 |         1 |
|         29 | Nisha Verma     |   36 | Female | Basic            | 2026-02-10       | 2026-08-01    |            19 |             2 |         1 |
|         36 | Janvi Jadeja    |   28 | Female | Basic            | 2025-05-11       | 2026-05-26    |            69 |             3 |         1 |
|         38 | Vishal Pandya   |   38 | Male   | Premium          | 2025-07-01       | 2026-10-18    |           152 |             5 |         0 |
|         41 | Hardik Chauhan  |   25 | Male   | Standard         | 2026-07-04       | 2026-10-18    |            18 |             5 |         0 |
|         50 | Amit Sharma     |   37 | Male   | Standard         | 2025-08-13       | 2026-08-11    |            99 |             1 |         1 |
|         53 | Payal Sheth     |   25 | Female | Basic            | 2025-10-20       | 2026-04-16    |            20 |             2 |         1 |
|         55 | Zoya Joshi      |   34 | Female | Premium          | 2026-08-22       | 2026-10-18    |            33 |             5 |         0 |
|         58 | Nisha Gohil     |   42 | Female | Premium          | 2026-07-01       | 2026-08-27    |            27 |             3 |         1 |
|         59 | Smit Kaur       |   38 | Male   | Basic            | 2026-01-24       | 2026-09-20    |            27 |             3 |         1 |
|         61 | Meera Desai     |   34 | Female | Standard         | 2025-09-11       | 2025-09-28    |             5 |             1 |         1 |
|         65 | Sahil Zala      |   24 | Male   | Standard         | 2025-12-16       | 2026-07-26    |            77 |             1 |         1 |
|         66 | Mansi Ansari    |   35 | Female | Standard         | 2026-03-22       | 2026-08-09    |            53 |             1 |         1 |
|         72 | Bhavna Ansari   |   35 | Female | Basic            | 2025-09-15       | 2026-09-26    |            36 |             1 |         1 |
|         74 | Sneha Modi      |   24 | Female | Basic            | 2026-07-01       | 2026-07-13    |             2 |             2 |         1 |
|         77 | Anjali Solanki  |   43 | Female | Standard         | 2026-09-26       | 2026-10-11    |             3 |             4 |         1 |
|         78 | Kinjal Kaur     |   42 | Female | Basic            | 2026-09-28       | 2026-10-16    |             1 |             3 |         1 |
|         79 | Nikhil Trivedi  |   35 | Male   | Basic            | 2025-01-03       | 2026-09-10    |            80 |             1 |         1 |
|         80 | Foram Dave      |   36 | Female | Standard         | 2026-04-10       | 2026-06-15    |            24 |             3 |         1 |
|         81 | Rahul Vyas      |   19 | Male   | Premium          | 2025-05-26       | 2025-08-25    |            51 |             2 |         1 |
|         83 | Raj Mehta       |   43 | Male   | Standard         | 2025-01-27       | 2026-09-15    |           173 |             1 |         1 |
|         86 | Divya Kotak     |   30 | Female | Premium          | 2026-07-18       | 2026-08-05    |             6 |             2 |         1 |
|         88 | Mansi Raval     |   31 | Female | Standard         | 2025-07-28       | 2025-10-10    |            27 |             2 |         1 |
|         89 | Pooja Patel     |   44 | Female | Basic            | 2025-06-12       | 2025-06-26    |             1 |             1 |         1 |
|         91 | Shreya Thakkar  |   38 | Female | Standard         | 2026-01-28       | 2026-07-07    |            43 |             4 |         1 |
|         92 | Nikhil Singh    |   31 | Male   | Basic            | 2026-06-04       | 2026-06-11    |             1 |             1 |         1 |
|         93 | Kinjal Kapoor   |   22 | Female | Basic            | 2026-07-11       | 2026-08-28    |             8 |             5 |         1 |
|         94 | Meet Jani       |   35 | Male   | Basic            | 2026-02-25       | 2026-09-10    |            25 |             4 |         1 |
|         98 | Kinjal Zala     |   18 | Female | Basic            | 2025-03-12       | 2026-01-07    |            58 |             3 |         1 |
|        102 | Urvi Dave       |   32 | Female | Standard         | 2025-06-11       | 2026-10-14    |           114 |             2 |         1 |
|        103 | Foram Verma     |   24 | Female | Premium          | 2026-05-10       | 2026-08-22    |            49 |             2 |         1 |
|        107 | Ritu Gohil      |   38 | Female | Standard         | 2025-06-29       | 2026-08-12    |           114 |             5 |         1 |
|        110 | Anjali Kotak    |   50 | Female | Basic            | 2026-07-04       | 2026-08-27    |             8 |             3 |         1 |
|        111 | Shreya Agarwal  |   37 | Female | Basic            | 2026-07-29       | 2026-09-02    |             5 |             2 |         1 |
|        112 | Nisha Modi      |   36 | Female | Standard         | 2025-04-30       | 2025-06-14    |            10 |             2 |         1 |
|        119 | Harsh Shah      |   22 | Male   | Standard         | 2025-01-17       | 2025-03-18    |            10 |             2 |         1 |
|        122 | Anjali Trivedi  |   44 | Female | Basic            | 2025-06-01       | 2025-10-26    |            22 |             2 |         1 |
|        125 | Zoya Reddy      |   27 | Female | Basic            | 2026-05-01       | 2026-05-29    |             2 |             1 |         1 |
|        128 | Meera Sharma    |   21 | Female | Basic            | 2026-07-24       | 2026-09-04    |             6 |             3 |         1 |
|        130 | Anjali Kapoor   |   33 | Female | Standard         | 2025-02-01       | 2026-08-05    |           110 |             2 |         1 |
|        131 | Sneha Agarwal   |   28 | Female | Premium          | 2026-09-03       | 2026-09-13    |             3 |             3 |         1 |
|        134 | Jay Kotak       |   38 | Male   | Premium          | 2025-02-26       | 2026-01-07    |           197 |             3 |         1 |
|        135 | Divya Reddy     |   39 | Female | Basic            | 2025-05-13       | 2026-01-10    |            32 |             3 |         1 |
|        140 | Bhavna Kapoor   |   47 | Female | Basic            | 2025-05-30       | 2025-09-02    |            13 |             3 |         1 |
|        143 | Krisha Desai    |   28 | Female | Basic            | 2025-10-21       | 2025-12-13    |             7 |             2 |         1 |
|        147 | Zoya Menon      |   30 | Female | Standard         | 2025-12-09       | 2026-02-02    |            15 |             2 |         1 |
|        152 | Darshan Menon   |   31 | Male   | Premium          | 2026-09-25       | 2026-10-08    |             4 |             1 |         1 |
|        163 | Meera Singh     |   37 | Female | Standard         | 2026-01-05       | 2026-10-08    |            77 |             3 |         1 |
|        165 | Sahil Solanki   |   30 | Male   | Standard         | 2025-12-07       | 2026-06-12    |            52 |             3 |         1 |
|        173 | Karan Kotak     |   21 | Male   | Standard         | 2025-02-01       | 2026-05-02    |            72 |             1 |         1 |
|        176 | Kunal Sheth     |   27 | Male   | Basic            | 2026-07-30       | 2026-09-08    |             6 |             1 |         1 |
|        179 | Nirav Agarwal   |   27 | Male   | Basic            | 2025-05-23       | 2026-02-06    |            20 |             2 |         1 |
|        180 | Kavya Jadeja    |   31 | Female | Basic            | 2025-03-30       | 2026-05-18    |            80 |             3 |         1 |
|        183 | Bhavin Vyas     |   24 | Male   | Basic            | 2025-08-19       | 2026-05-18    |            49 |             3 |         1 |
|        184 | Riya Jadeja     |   31 | Female | Basic            | 2026-10-03       | 2026-10-14    |             1 |             2 |         1 |
|        185 | Manav Menon     |   38 | Male   | Premium          | 2025-01-30       | 2026-09-19    |           212 |             1 |         1 |
|        194 | Shreya Vyas     |   38 | Female | Basic            | 2025-04-10       | 2026-03-30    |            50 |             2 |         1 |
|        200 | Dhruv Patel     |   22 | Male   | Basic            | 2026-03-05       | 2026-09-04    |            18 |             2 |         1 |
|        204 | Nidhi Thakkar   |   38 | Female | Basic            | 2025-10-08       | 2026-08-04    |            46 |             2 |         1 |
|        206 | Ritu Thakkar    |   27 | Female | Basic            | 2026-07-06       | 2026-09-22    |            12 |             1 |         1 |
|        207 | Jay Joshi       |   26 | Male   | Standard         | 2025-02-23       | 2026-02-03    |           111 |             1 |         1 |
|        217 | Foram Vyas      |   18 | Female | Basic            | 2025-08-15       | 2025-10-29    |             9 |             2 |         1 |
|        219 | Dev Raval       |   23 | Male   | Premium          | 2025-04-25       | 2026-10-01    |           173 |             2 |         1 |
|        222 | Tanvi Shah      |   35 | Female | Standard         | 2026-08-16       | 2026-09-19    |             7 |             1 |         1 |
|        224 | Bhavna Jani     |   31 | Female | Basic            | 2026-01-22       | 2026-04-07    |            11 |             2 |         1 |
|        238 | Nisha Nair      |   25 | Female | Basic            | 2026-02-28       | 2026-10-14    |            23 |             1 |         1 |
|        242 | Bhavin Joshi    |   21 | Male   | Standard         | 2026-02-27       | 2026-08-14    |            34 |             3 |         1 |
|        252 | Vivek Kaur      |   45 | Male   | Basic            | 2025-03-19       | 2026-05-06    |            78 |             2 |         1 |
|        254 | Komal Solanki   |   32 | Female | Standard         | 2025-03-26       | 2026-04-26    |           127 |             2 |         1 |
|        256 | Hetal Jadeja    |   32 | Female | Standard         | 2025-04-16       | 2026-04-20    |           104 |             2 |         1 |
|        274 | Payal Desai     |   40 | Female | Standard         | 2026-07-04       | 2026-08-21    |             9 |             1 |         1 |
|        276 | Nisha Trivedi   |   24 | Female | Standard         | 2025-11-17       | 2026-04-29    |            29 |             2 |         1 |
|        278 | Om Pandya       |   34 | Male   | Standard         | 2025-05-24       | 2026-08-05    |           113 |             1 |         1 |
|        281 | Sneha Ansari    |   18 | Female | Standard         | 2026-06-08       | 2026-06-29    |             4 |             2 |         1 |
|        287 | Jaydeep Reddy   |   39 | Male   | Standard         | 2026-05-17       | 2026-07-31    |            22 |             2 |         1 |
|        291 | Meet Dholakia   |   36 | Male   | Standard         | 2025-02-17       | 2026-06-09    |            73 |             4 |         1 |
|        292 | Mitul Ansari    |   18 | Male   | Basic            | 2026-03-15       | 2026-09-14    |            33 |             4 |         1 |
|        294 | Rahul Trivedi   |   36 | Male   | Standard         | 2025-01-02       | 2025-03-29    |            15 |             1 |         1 |
|        296 | Vivek Reddy     |   18 | Male   | Basic            | 2025-11-03       | 2026-01-17    |            11 |             3 |         1 |
|        298 | Kinjal Nair     |   28 | Female | Basic            | 2025-04-13       | 2025-08-24    |            19 |             2 |         1 |
|        301 | Kunal Jani      |   40 | Male   | Standard         | 2026-06-25       | 2026-10-17    |            44 |             5 |         0 |
|        311 | Rohan Shah      |   32 | Male   | Basic            | 2025-06-03       | 2026-10-14    |            88 |             2 |         1 |
|        312 | Meera Reddy     |   42 | Female | Basic            | 2025-11-24       | 2026-01-09    |             6 |             1 |         1 |
|        314 | Anjali Jadeja   |   18 | Female | Standard         | 2026-01-13       | 2026-06-24    |            53 |             1 |         1 |
|        319 | Smit Kotak      |   42 | Male   | Basic            | 2025-05-14       | 2026-02-12    |            48 |             4 |         1 |
|        320 | Foram Reddy     |   37 | Female | Basic            | 2025-10-06       | 2026-01-24    |            10 |             3 |         1 |
|        321 | Harsh Sharma    |   37 | Male   | Basic            | 2026-07-03       | 2026-10-16    |            10 |             2 |         1 |
|        326 | Meet Verma      |   37 | Male   | Premium          | 2025-03-18       | 2025-05-30    |            24 |             2 |         1 |
|        328 | Sneha Khan      |   46 | Female | Basic            | 2025-07-11       | 2026-03-03    |            42 |             1 |         1 |
|        329 | Smit Dave       |   18 | Male   | Standard         | 2025-03-31       | 2025-08-25    |            36 |             2 |         1 |
|        331 | Nisha Vora      |   28 | Female | Basic            | 2026-09-04       | 2026-09-28    |             1 |             5 |         1 |
|        333 | Hardik Parmar   |   18 | Male   | Basic            | 2025-06-27       | 2026-05-03    |            35 |             3 |         1 |
|        335 | Hetal Modi      |   33 | Female | Basic            | 2026-09-09       | 2026-10-02    |             3 |             2 |         1 |
|        347 | Vivek Menon     |   33 | Male   | Standard         | 2026-07-08       | 2026-08-20    |             9 |             1 |         1 |
|        348 | Janvi Jadeja    |   37 | Female | Premium          | 2025-06-07       | 2025-06-15    |             3 |             1 |         1 |
|        350 | Urvi Verma      |   32 | Female | Basic            | 2026-07-12       | 2026-09-04    |             9 |             2 |         1 |
|        351 | Neha Verma      |   25 | Female | Premium          | 2026-08-01       | 2026-08-20    |             5 |             2 |         1 |
|        355 | Darshan Kaur    |   36 | Male   | Basic            | 2026-09-02       | 2026-09-13    |             1 |             2 |         1 |
|        363 | Dev Pandya      |   44 | Male   | Basic            | 2026-06-21       | 2026-10-18    |            11 |             5 |         0 |
|        364 | Bhavin Joshi    |   37 | Male   | Basic            | 2026-04-13       | 2026-07-21    |            15 |             1 |         1 |
|        369 | Foram Chauhan   |   24 | Female | Basic            | 2025-09-16       | 2026-02-24    |            25 |             3 |         1 |
|        373 | Dhara Reddy     |   25 | Female | Standard         | 2025-10-30       | 2026-06-08    |            54 |             3 |         1 |
|        379 | Harsh Bhatt     |   18 | Male   | Premium          | 2026-04-14       | 2026-06-06    |            29 |             2 |         1 |
|        380 | Arjun Joshi     |   54 | Male   | Basic            | 2025-10-08       | 2026-01-09    |            13 |             1 |         1 |
|        381 | Harsh Kaur      |   25 | Male   | Premium          | 2026-01-28       | 2026-06-20    |            47 |             2 |         1 |
|        382 | Amit Reddy      |   25 | Male   | Standard         | 2026-06-28       | 2026-09-29    |            14 |             3 |         1 |
|        383 | Jaydeep Khan    |   30 | Male   | Standard         | 2025-11-10       | 2025-12-10    |             6 |             1 |         1 |
|        384 | Zoya Gohil      |   35 | Female | Basic            | 2026-05-17       | 2026-07-11    |             5 |             4 |         1 |
|        386 | Parth Verma     |   57 | Male   | Standard         | 2026-10-01       | 2026-10-08    |             2 |             3 |         1 |
|        389 | Dev Vyas        |   28 | Male   | Standard         | 2026-09-16       | 2026-10-01    |             5 |             5 |         1 |
|        393 | Kavya Joshi     |   36 | Female | Basic            | 2025-10-25       | 2026-10-13    |            39 |             3 |         1 |
|        396 | Komal Singh     |   37 | Female | Standard         | 2025-06-20       | 2026-06-18    |           117 |             5 |         1 |
|        397 | Vivek Singh     |   40 | Male   | Standard         | 2026-03-25       | 2026-07-07    |            35 |             2 |         1 |
|        400 | Isha Jadeja     |   30 | Female | Premium          | 2026-09-20       | 2026-10-02    |             5 |             2 |         1 |
|        401 | Kinjal Pandya   |   41 | Female | Basic            | 2025-10-12       | 2026-02-10    |            17 |             2 |         1 |
|        407 | Rohan Pandya    |   18 | Male   | Standard         | 2026-02-24       | 2026-08-06    |            32 |             1 |         1 |
|        409 | Hardik Raval    |   20 | Male   | Standard         | 2026-05-26       | 2026-06-14    |             5 |             2 |         1 |
|        415 | Dhara Zala      |   28 | Female | Premium          | 2026-06-20       | 2026-08-14    |            16 |             3 |         1 |
|        419 | Simran Singh    |   55 | Female | Basic            | 2026-07-20       | 2026-08-28    |             3 |             4 |         1 |
|        425 | Anjali Khan     |   33 | Female | Basic            | 2026-01-05       | 2026-10-10    |            36 |             2 |         1 |
|        428 | Krisha Vora     |   42 | Female | Basic            | 2025-02-14       | 2025-09-06    |            23 |             1 |         1 |
|        436 | Vivek Mehta     |   49 | Male   | Basic            | 2026-09-03       | 2026-10-15    |             7 |             2 |         1 |
|        437 | Riya Singh      |   46 | Female | Basic            | 2025-07-08       | 2026-09-15    |            45 |             1 |         1 |
|        438 | Vishal Jadeja   |   22 | Male   | Standard         | 2026-07-17       | 2026-08-01    |             3 |             1 |         1 |
|        439 | Nidhi Khan      |   41 | Female | Basic            | 2026-09-27       | 2026-10-07    |             1 |             2 |         1 |
|        442 | Hetal Sharma    |   40 | Female | Basic            | 2026-09-14       | 2026-09-29    |             2 |             1 |         1 |
|        443 | Nikhil Desai    |   29 | Male   | Premium          | 2026-10-09       | 2026-10-18    |             5 |             4 |         0 |
|        456 | Nirav Rathod    |   29 | Male   | Standard         | 2026-06-08       | 2026-09-15    |            31 |             4 |         1 |
|        461 | Tanvi Bhatt     |   46 | Female | Basic            | 2026-06-20       | 2026-06-27    |             1 |             1 |         1 |
|        468 | Hardik Rathod   |   18 | Male   | Standard         | 2026-03-26       | 2026-09-17    |            65 |             2 |         1 |
|        469 | Rohan Vora      |   25 | Male   | Basic            | 2025-02-06       | 2025-02-13    |             1 |             1 |         1 |
|        470 | Payal Kotak     |   31 | Female | Basic            | 2026-02-09       | 2026-04-08    |             7 |             3 |         1 |
|        472 | Mitul Kotak     |   27 | Male   | Standard         | 2025-09-25       | 2026-06-18    |            46 |             1 |         1 |
|        476 | Jaydeep Verma   |   42 | Male   | Basic            | 2025-04-06       | 2026-03-29    |            30 |             4 |         1 |
|        482 | Mitul Vyas      |   27 | Male   | Standard         | 2026-04-17       | 2026-10-17    |            27 |             3 |         0 |
|        483 | Arjun Agarwal   |   26 | Male   | Standard         | 2025-08-31       | 2026-07-17    |            74 |             1 |         1 |
|        486 | Kunal Shah      |   18 | Male   | Basic            | 2026-05-27       | 2026-10-13    |            19 |             2 |         1 |
|        488 | Shreya Sharma   |   27 | Female | Basic            | 2025-12-09       | 2026-06-18    |            27 |             4 |         1 |
|        489 | Bhavna Patel    |   24 | Female | Standard         | 2026-09-13       | 2026-10-08    |             7 |             2 |         1 |
|        494 | Chirag Solanki  |   18 | Male   | Standard         | 2025-03-23       | 2026-05-10    |            72 |             1 |         1 |
|        495 | Hetal Joshi     |   40 | Female | Standard         | 2025-03-27       | 2025-09-09    |            28 |             4 |         1 |
|        499 | Nisha Khan      |   25 | Female | Basic            | 2025-11-12       | 2026-04-01    |            13 |             1 |         1 |
|        503 | Divya Zala      |   35 | Female | Premium          | 2025-07-06       | 2025-09-07    |            31 |             2 |         1 |
|        504 | Foram Dholakia  |   23 | Female | Basic            | 2025-01-20       | 2026-07-28    |            43 |             5 |         1 |
|        505 | Tanvi Gohil     |   28 | Female | Basic            | 2025-06-04       | 2025-09-30    |            13 |             2 |         1 |
|        508 | Parth Raval     |   36 | Male   | Basic            | 2025-02-04       | 2025-05-18    |            14 |             5 |         1 |
|        512 | Payal Trivedi   |   27 | Female | Basic            | 2026-05-27       | 2026-08-28    |            17 |             5 |         1 |
|        515 | Kunal Raval     |   21 | Male   | Standard         | 2026-08-04       | 2026-09-24    |            11 |             2 |         1 |
|        517 | Ritu Rathod     |   41 | Female | Basic            | 2026-09-28       | 2026-10-16    |             1 |             5 |         1 |
|        518 | Riya Sheth      |   23 | Female | Standard         | 2026-07-19       | 2026-08-31    |             9 |             2 |         1 |
|        528 | Yash Patel      |   29 | Male   | Standard         | 2025-11-06       | 2026-03-06    |            24 |             2 |         1 |
|        529 | Nisha Jadeja    |   20 | Female | Standard         | 2025-04-07       | 2026-04-13    |            69 |             1 |         1 |
|        535 | Kavya Vora      |   40 | Female | Standard         | 2025-06-01       | 2025-07-20    |            12 |             3 |         1 |
|        537 | Kunal Kotak     |   28 | Male   | Standard         | 2026-06-21       | 2026-07-07    |             3 |             2 |         1 |
|        538 | Vivek Singh     |   27 | Male   | Basic            | 2025-12-23       | 2026-06-24    |            26 |             1 |         1 |
|        540 | Isha Trivedi    |   18 | Female | Basic            | 2025-02-25       | 2025-08-02    |            28 |             3 |         1 |
|        541 | Arjun Vyas      |   28 | Male   | Basic            | 2026-07-05       | 2026-09-19    |            10 |             1 |         1 |
|        543 | Nikhil Pandya   |   37 | Male   | Standard         | 2025-10-05       | 2026-09-12    |           128 |             1 |         1 |
|        545 | Krisha Sharma   |   40 | Female | Standard         | 2025-04-01       | 2026-09-02    |           198 |             2 |         1 |
|        549 | Rahul Solanki   |   23 | Male   | Basic            | 2026-09-12       | 2026-10-06    |             2 |             3 |         1 |
|        555 | Foram Agarwal   |   35 | Female | Standard         | 2025-06-17       | 2025-07-10    |             5 |             5 |         1 |
|        566 | Dhruv Shah      |   44 | Male   | Standard         | 2025-09-17       | 2026-06-05    |            92 |             2 |         1 |
|        568 | Khushi Jadeja   |   43 | Female | Premium          | 2025-08-01       | 2025-10-22    |            22 |             2 |         1 |
|        569 | Vishal Mehta    |   23 | Male   | Basic            | 2025-03-31       | 2026-06-07    |            84 |             1 |         1 |
|        571 | Nidhi Agarwal   |   45 | Female | Standard         | 2026-07-18       | 2026-09-23    |            12 |             3 |         1 |
|        580 | Komal Khan      |   30 | Female | Basic            | 2025-06-02       | 2025-06-24    |             2 |             2 |         1 |
|        582 | Kunal Solanki   |   36 | Male   | Basic            | 2025-11-06       | 2026-04-16    |            15 |             2 |         1 |
|        586 | Vivek Sheth     |   21 | Male   | Standard         | 2025-11-16       | 2026-05-01    |            50 |             1 |         1 |
|        587 | Dhruv Dave      |   30 | Male   | Basic            | 2025-05-01       | 2025-10-16    |            18 |             1 |         1 |
|        588 | Dhruv Zala      |   39 | Male   | Basic            | 2025-11-23       | 2026-04-24    |            21 |             1 |         1 |
|        594 | Aditi Patel     |   27 | Female | Basic            | 2025-04-26       | 2026-08-18    |            84 |             1 |         1 |
|        605 | Shreya Singh    |   49 | Female | Standard         | 2025-05-18       | 2026-04-21    |            51 |             3 |         1 |
|        606 | Dhara Kaur      |   57 | Female | Premium          | 2025-05-20       | 2026-04-20    |           191 |             4 |         1 |
|        610 | Kavya Sheth     |   27 | Female | Basic            | 2026-09-17       | 2026-10-09    |             3 |             3 |         1 |
|        611 | Darshan Zala    |   34 | Male   | Basic            | 2025-12-18       | 2026-10-17    |            39 |             4 |         0 |
|        612 | Janvi Menon     |   24 | Female | Basic            | 2025-10-29       | 2025-11-23    |             3 |             2 |         1 |
|        618 | Neha Verma      |   22 | Female | Standard         | 2025-04-29       | 2026-08-24    |           118 |             2 |         1 |
|        622 | Dev Menon       |   43 | Male   | Standard         | 2025-07-04       | 2026-10-17    |           146 |             5 |         0 |
|        623 | Rahul Sharma    |   18 | Male   | Basic            | 2025-10-18       | 2025-11-11    |             1 |             1 |         1 |
|        624 | Raj Vyas        |   29 | Male   | Standard         | 2025-05-03       | 2025-09-20    |            33 |             3 |         1 |
|        628 | Riya Sharma     |   35 | Female | Premium          | 2025-09-23       | 2025-11-06    |            12 |             3 |         1 |
|        631 | Om Parmar       |   54 | Male   | Premium          | 2026-05-09       | 2026-09-30    |            89 |             2 |         1 |
|        633 | Anjali Ansari   |   32 | Female | Basic            | 2026-07-22       | 2026-09-16    |             8 |             1 |         1 |
|        635 | Rohan Bhatt     |   61 | Male   | Basic            | 2026-02-03       | 2026-06-28    |            22 |             2 |         1 |
|        641 | Arjun Nair      |   33 | Male   | Basic            | 2025-05-04       | 2026-07-10    |            41 |             2 |         1 |
|        642 | Mitul Solanki   |   19 | Male   | Premium          | 2025-02-11       | 2026-03-10    |           219 |             1 |         1 |
|        648 | Rohan Agarwal   |   37 | Male   | Basic            | 2026-03-22       | 2026-09-02    |            28 |             3 |         1 |
|        650 | Zoya Bhatt      |   29 | Female | Standard         | 2025-11-30       | 2026-02-01    |            14 |             1 |         1 |
|        651 | Kinjal Bhatt    |   27 | Female | Standard         | 2026-05-12       | 2026-09-07    |            21 |             4 |         1 |
|        660 | Mitul Ansari    |   65 | Male   | Standard         | 2026-02-20       | 2026-10-08    |            54 |             2 |         1 |
|        665 | Hardik Parmar   |   23 | Male   | Standard         | 2026-03-10       | 2026-04-02    |             5 |             2 |         1 |
|        667 | Dhruv Ansari    |   39 | Male   | Basic            | 2025-03-20       | 2026-01-03    |            25 |             1 |         1 |
|        668 | Vishal Nair     |   36 | Male   | Standard         | 2026-10-05       | 2026-10-15    |             3 |             2 |         1 |
|        669 | Kunal Khan      |   19 | Male   | Basic            | 2025-07-13       | 2026-10-09    |            77 |             3 |         1 |
|        671 | Kavya Modi      |   18 | Female | Basic            | 2025-09-24       | 2026-04-09    |            37 |             3 |         1 |
|        673 | Bhavin Kapoor   |   34 | Male   | Premium          | 2026-08-12       | 2026-09-04    |             9 |             1 |         1 |
|        677 | Nirav Raval     |   29 | Male   | Standard         | 2025-02-11       | 2026-09-05    |           101 |             1 |         1 |
|        680 | Sagar Agarwal   |   40 | Male   | Basic            | 2026-03-14       | 2026-06-24    |             7 |             2 |         1 |
|        685 | Aditi Jadeja    |   31 | Female | Standard         | 2025-06-07       | 2026-10-16    |           150 |             2 |         1 |
|        690 | Krisha Desai    |   34 | Female | Standard         | 2026-10-06       | 2026-10-13    |             2 |             1 |         1 |
|        692 | Shreya Kapoor   |   19 | Female | Basic            | 2026-06-15       | 2026-09-29    |            14 |             2 |         1 |
|        695 | Isha Raval      |   41 | Female | Standard         | 2025-12-17       | 2026-05-28    |            25 |             3 |         1 |
|        696 | Harsh Kapoor    |   24 | Male   | Standard         | 2025-11-11       | 2026-01-23    |            28 |             2 |         1 |
|        697 | Karan Patel     |   34 | Male   | Basic            | 2025-04-21       | 2026-10-05    |            77 |             2 |         1 |
|        713 | Parth Raval     |   28 | Male   | Standard         | 2025-02-03       | 2025-12-17    |           114 |             1 |         1 |
|        716 | Nidhi Joshi     |   23 | Female | Basic            | 2025-02-16       | 2026-03-05    |            44 |             3 |         1 |
|        719 | Neha Ansari     |   26 | Female | Standard         | 2026-03-08       | 2026-09-09    |            48 |             1 |         1 |
|        722 | Yash Verma      |   38 | Male   | Basic            | 2026-08-11       | 2026-09-01    |             3 |             5 |         1 |
|        723 | Meet Menon      |   30 | Male   | Standard         | 2026-03-14       | 2026-10-10    |            35 |             3 |         1 |
|        724 | Zoya Zala       |   43 | Female | Basic            | 2026-03-01       | 2026-08-14    |            22 |             3 |         1 |
|        725 | Amit Patel      |   24 | Male   | Basic            | 2026-05-27       | 2026-09-30    |            13 |             2 |         1 |
|        728 | Mansi Pandya    |   41 | Female | Basic            | 2026-09-08       | 2026-09-30    |             1 |             1 |         1 |
|        734 | Sagar Kaur      |   36 | Male   | Basic            | 2025-04-20       | 2026-02-02    |            36 |             1 |         1 |
|        736 | Sahil Thakkar   |   47 | Male   | Standard         | 2025-11-12       | 2026-09-25    |            50 |             3 |         1 |
|        743 | Aarav Kotak     |   34 | Male   | Standard         | 2025-04-24       | 2026-10-11    |           171 |             3 |         1 |
|        746 | Sagar Jadeja    |   40 | Male   | Standard         | 2026-10-04       | 2026-10-11    |             2 |             1 |         1 |
|        747 | Rohan Kotak     |   23 | Male   | Basic            | 2026-01-12       | 2026-03-20    |             5 |             2 |         1 |
|        748 | Shreya Dholakia |   23 | Female | Basic            | 2025-07-28       | 2026-09-24    |            71 |             1 |         1 |
|        757 | Payal Kapoor    |   18 | Female | Standard         | 2026-03-27       | 2026-05-11    |             7 |             1 |         1 |
|        758 | Tanvi Pandya    |   25 | Female | Standard         | 2026-03-23       | 2026-08-03    |            21 |             2 |         1 |
|        759 | Kavya Dholakia  |   42 | Female | Basic            | 2025-12-24       | 2026-05-25    |            14 |             1 |         1 |
|        765 | Anjali Kotak    |   31 | Female | Standard         | 2026-02-13       | 2026-09-26    |            44 |             2 |         1 |
|        772 | Bhavna Verma    |   25 | Female | Standard         | 2026-05-31       | 2026-10-03    |            24 |             1 |         1 |
|        774 | Dhruv Rathod    |   39 | Male   | Basic            | 2026-09-11       | 2026-10-09    |             2 |             2 |         1 |
|        776 | Foram Kotak     |   33 | Female | Premium          | 2025-03-31       | 2025-04-21    |             6 |             3 |         1 |
|        778 | Payal Ansari    |   44 | Female | Basic            | 2026-03-09       | 2026-04-27    |             8 |             3 |         1 |
|        787 | Aarav Khan      |   38 | Male   | Basic            | 2026-05-31       | 2026-06-23    |             2 |             1 |         1 |
|        791 | Sneha Dave      |   28 | Female | Standard         | 2025-04-12       | 2026-04-26    |            87 |             1 |         1 |
|        792 | Mitul Singh     |   18 | Male   | Standard         | 2025-01-07       | 2026-05-14    |           114 |             2 |         1 |
|        793 | Nikhil Agarwal  |   29 | Male   | Standard         | 2025-09-09       | 2026-10-06    |           108 |             3 |         1 |
|        795 | Mitul Kapoor    |   33 | Male   | Standard         | 2025-03-13       | 2026-02-05    |            81 |             3 |         1 |
|        797 | Zoya Kotak      |   42 | Female | Premium          | 2025-11-18       | 2026-10-17    |           193 |             5 |         0 |
|        799 | Urvi Kotak      |   34 | Female | Basic            | 2026-07-05       | 2026-10-12    |            15 |             4 |         1 |
|        807 | Ritu Singh      |   34 | Female | Basic            | 2026-04-14       | 2026-08-30    |            24 |             1 |         1 |
|        811 | Vivek Jadeja    |   21 | Male   | Basic            | 2026-08-10       | 2026-09-14    |             6 |             3 |         1 |
|        816 | Vivek Zala      |   43 | Male   | Basic            | 2025-01-20       | 2025-08-25    |            22 |             3 |         1 |
|        817 | Anjali Zala     |   24 | Female | Basic            | 2025-01-24       | 2025-08-03    |            23 |             4 |         1 |
|        819 | Harsh Modi      |   44 | Male   | Basic            | 2025-11-30       | 2026-01-05    |             3 |             1 |         1 |
|        820 | Rahul Reddy     |   27 | Male   | Basic            | 2025-05-04       | 2026-01-11    |            41 |             2 |         1 |
|        829 | Khushi Menon    |   45 | Female | Standard         | 2025-01-03       | 2026-10-17    |           238 |             5 |         0 |
|        830 | Hetal Dholakia  |   33 | Female | Standard         | 2026-07-06       | 2026-10-04    |            27 |             2 |         1 |
|        839 | Amit Parmar     |   51 | Male   | Standard         | 2025-11-20       | 2026-03-06    |            24 |             4 |         1 |
|        843 | Smit Raval      |   28 | Male   | Basic            | 2025-02-04       | 2025-04-18    |            12 |             1 |         1 |
|        844 | Neha Modi       |   30 | Female | Standard         | 2026-03-19       | 2026-09-15    |            29 |             1 |         1 |
|        849 | Divya Zala      |   32 | Female | Basic            | 2025-12-18       | 2025-12-29    |             1 |             3 |         1 |
|        852 | Khushi Modi     |   43 | Female | Basic            | 2025-06-16       | 2026-09-14    |            77 |             1 |         1 |
|        853 | Sagar Shah      |   23 | Male   | Standard         | 2025-08-07       | 2026-08-25    |           128 |             3 |         1 |
|        854 | Riya Kotak      |   21 | Female | Basic            | 2025-01-07       | 2025-03-30    |             9 |             2 |         1 |
|        856 | Ritu Rathod     |   43 | Female | Basic            | 2026-07-22       | 2026-08-23    |             2 |             3 |         1 |
|        857 | Aarav Gohil     |   20 | Male   | Basic            | 2025-08-04       | 2025-12-11    |            15 |             2 |         1 |
|        858 | Dev Kaur        |   42 | Male   | Premium          | 2025-03-08       | 2025-07-26    |            79 |             1 |         1 |
|        865 | Tanvi Jadeja    |   44 | Female | Basic            | 2026-06-16       | 2026-09-05    |             6 |             2 |         1 |
|        868 | Nisha Parmar    |   35 | Female | Basic            | 2025-03-15       | 2026-10-02    |            56 |             1 |         1 |
|        872 | Ritu Ansari     |   30 | Female | Basic            | 2025-03-29       | 2025-10-14    |            25 |             4 |         1 |
|        878 | Sagar Jani      |   34 | Male   | Basic            | 2025-08-27       | 2026-05-29    |            22 |             1 |         1 |
|        879 | Manav Reddy     |   37 | Male   | Basic            | 2025-04-24       | 2026-07-03    |            57 |             1 |         1 |
|        894 | Chirag Pandya   |   32 | Male   | Basic            | 2026-06-09       | 2026-07-27    |             5 |             2 |         1 |
|        895 | Sagar Zala      |   24 | Male   | Basic            | 2025-04-19       | 2025-10-20    |            14 |             3 |         1 |
|        901 | Yash Solanki    |   30 | Male   | Standard         | 2025-03-03       | 2026-08-02    |           114 |             1 |         1 |
|        908 | Nikhil Thakkar  |   45 | Male   | Basic            | 2026-01-04       | 2026-04-06    |            12 |             2 |         1 |
|        910 | Om Rathod       |   18 | Male   | Basic            | 2026-04-20       | 2026-07-08    |             9 |             2 |         1 |
|        911 | Arjun Gohil     |   30 | Male   | Premium          | 2025-01-05       | 2026-06-08    |           281 |             2 |         1 |
|        920 | Ritu Nair       |   18 | Female | Premium          | 2026-02-12       | 2026-10-17    |           159 |             5 |         0 |
|        924 | Anjali Jani     |   51 | Female | Basic            | 2025-03-07       | 2025-11-09    |            32 |             3 |         1 |
|        925 | Aarav Joshi     |   29 | Male   | Standard         | 2025-02-12       | 2026-08-07    |           183 |             2 |         1 |
|        928 | Kinjal Kotak    |   27 | Female | Standard         | 2025-05-23       | 2025-07-31    |            24 |             1 |         1 |
|        929 | Sahil Raval     |   22 | Male   | Standard         | 2026-02-28       | 2026-10-17    |            89 |             5 |         0 |
|        937 | Mansi Jadeja    |   41 | Female | Basic            | 2025-09-23       | 2025-11-13    |             4 |             2 |         1 |
|        940 | Vivek Kotak     |   40 | Male   | Basic            | 2026-04-17       | 2026-07-08    |            14 |             2 |         1 |
|        951 | Kinjal Jani     |   29 | Female | Basic            | 2025-05-03       | 2025-09-11    |            17 |             3 |         1 |
|        960 | Isha Kaur       |   37 | Female | Basic            | 2025-09-19       | 2026-08-24    |            62 |             2 |         1 |
|        963 | Raj Solanki     |   36 | Male   | Basic            | 2026-07-16       | 2026-09-03    |             7 |             2 |         1 |
|        964 | Payal Chauhan   |   34 | Female | Basic            | 2025-08-20       | 2025-10-16    |             6 |             5 |         1 |
|        965 | Pooja Vyas      |   38 | Female | Basic            | 2026-05-17       | 2026-08-21    |            15 |             4 |         1 |
|        969 | Komal Ansari    |   24 | Female | Basic            | 2025-08-23       | 2025-10-13    |             9 |             2 |         1 |
|        972 | Krisha Zala     |   30 | Female | Standard         | 2026-02-20       | 2026-04-16    |            20 |             3 |         1 |
|        977 | Urvi Dholakia   |   32 | Female | Standard         | 2025-11-02       | 2026-10-17    |            81 |             5 |         0 |
|        978 | Bhavna Shah     |   32 | Female | Basic            | 2026-05-19       | 2026-10-08    |            19 |             1 |         1 |
|        979 | Sagar Dholakia  |   47 | Male   | Basic            | 2026-04-27       | 2026-07-19    |             9 |             4 |         1 |
|        980 | Pooja Raval     |   32 | Female | Standard         | 2026-03-26       | 2026-07-01    |            31 |             1 |         1 |
|        983 | Krisha Jani     |   47 | Female | Standard         | 2025-05-10       | 2026-10-11    |            79 |             3 |         1 |
|        991 | Rahul Rathod    |   31 | Male   | Basic            | 2025-04-25       | 2025-05-15    |             3 |             3 |         1 |
|        993 | Riya Jani       |   35 | Female | Standard         | 2026-09-09       | 2026-10-04    |             9 |             4 |         1 |
|        997 | Manav Chauhan   |   30 | Male   | Basic            | 2026-08-03       | 2026-09-03    |             5 |             2 |         1 |
|       1000 | Yash Chauhan    |   26 | Male   | Standard         | 2025-06-25       | 2026-04-01    |            58 |             1 |         1 |
+------------+-----------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+
290 rows in set (0.00 sec)


-- 5 Churn rate by SubscriptionType.

select SubscriptionType,
       count(case when IsChurned =  1 then 1 end ) as ChuredCustomer
from customersubscriptions
group by SubscriptionType ;


-- OutPut

+------------------+----------------+
| SubscriptionType | ChuredCustomer |
+------------------+----------------+
| Basic            |            147 |
| Standard         |            102 |
| Premium          |             27 |
+------------------+----------------+
3 rows in set (0.00 sec)



-- 6 List Top 10 customers with longest subscriptions (based on SubscriptionDate). 
select   CustomerID,
        Name,
        SubscriptionDate,
         datediff(curdate(),SubscriptionDate) as subscriptions_Day 
from customersubscriptions order by subscriptions_Day desc limit 10 ;


-- OutPut
+------------+----------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+-------------------+
| CustomerID | Name           | Age  | Gender | SubscriptionType | SubscriptionDate | LastLoginDate | TotalSessions | FeedbackScore | IsChurned | subscriptions_Day |
+------------+----------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+-------------------+
|        403 | Ritu Patel     |   39 | Female | Standard         | 2025-01-01       | 2026-12-06    |           207 |             4 |         0 |               716 |
|        824 | Nisha Jadeja   |   37 | Female | Standard         | 2025-01-02       | 2026-12-09    |           211 |             5 |         0 |               715 |
|        294 | Rahul Trivedi  |   36 | Male   | Standard         | 2025-01-02       | 2025-03-29    |            15 |             1 |         1 |               715 |
|         79 | Nikhil Trivedi |   35 | Male   | Basic            | 2025-01-03       | 2026-09-10    |            80 |             1 |         1 |               714 |
|        829 | Khushi Menon   |   45 | Female | Standard         | 2025-01-03       | 2026-10-17    |           238 |             5 |         0 |               714 |
|        225 | Om Kotak       |   18 | Male   | Basic            | 2025-01-04       | 2026-11-05    |            87 |             5 |         0 |               713 |
|        760 | Janvi Nair     |   41 | Female | Standard         | 2025-01-05       | 2026-11-22    |           132 |             5 |         0 |               712 |
|        911 | Arjun Gohil    |   30 | Male   | Premium          | 2025-01-05       | 2026-06-08    |           281 |             2 |         1 |               712 |
|        792 | Mitul Singh    |   18 | Male   | Standard         | 2025-01-07       | 2026-05-14    |           114 |             2 |         1 |               710 |
|        854 | Riya Kotak     |   21 | Female | Basic            | 2025-01-07       | 2025-03-30    |             9 |             2 |         1 |               710 |
+------------+----------------+------+--------+------------------+------------------+---------------+---------------+---------------+-----------+-------------------+
10 rows in set (0.00 sec)


-- 7 Age group-wise churn analysis (e.g., 18–25, 26–35, etc.).

select  
         case 
         when Age between 18 and 25 then '18-25'
         when Age between 26 and 35 then '26-35'
         when Age between 36 and 45 then '36-45'
         when Age between 46 and 55 then '46-55'
         when Age between 56 and 65 then '56-65'
         end as Age_Group,
         count(case when IsChurned = 0 then 1 end) as ChurnRate
from customersubscriptions
group by Age_Group order by Age_Group asc;


-- OutPut
+-----------+-----------+
| Age_Group | ChurnRate |
+-----------+-----------+
| 18-25     |       179 |
| 26-35     |       298 |
| 36-45     |       207 |
| 46-55     |        36 |
| 56-65     |         4 |
+-----------+-----------+
5 rows in set (0.00 sec)