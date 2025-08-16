Software System Development

Lab - 2 Activity

Name- Nilkanta Karak
Roll Number -2025201031
MTECH CSE


File included
0.lab2.database.sql-Dataset
1. q1.sql  -> Procedure ListAllSubscribers()
2. q2.sql  -> Procedure GetWatchHistoryBySubscriber(IN sub_id INT)
3. q3.sql  -> Procedure AddSubscriberIfNotExists(IN subName VARCHAR(100))
4. q4.sql  -> Procedure SendWatchTimeReport()
5. q5.sql  -> Procedure SubscriberWatchHistoryReport()
6. README.TXT -> This instruction file


Steps for execution
1.Open MySQL Workbench and connect to  MySQL server(may be root).
2.Create and select the database schema:
  CREATE DATABASE IF NOT EXISTS Lab2DB;
   USE Lab2DB;(already added in the file in this case).
3.Run the setup script (setup.sql) if provided.
  This will create tables (Shows, Subscribers, WatchHistory) and insert sample data.
4.Execute the SQL files one by one:
  In q1.sql,open and run it → Creates ListAllSubscribers()
  In q2.sql,open and run it → Creates GetWatchHistoryBySubscriber()
  In q3.sql,open and run it → Creates AddSubscriberIfNotExists()
  In q4.sql,open and run it → Creates SendWatchTimeReport()
  In q5.sql,open and run it → Creates SubscriberWatchHistoryReport()

5.verify the output with desired values
