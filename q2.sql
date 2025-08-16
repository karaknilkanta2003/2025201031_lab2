use Lab2DB;

drop procedure if exists GetWatchHistoryBySubscriber;
DELIMITER $$

create procedure GetWatchHistoryBySubscriber(IN sub_id INT)
BEGIN
    select s.SubscriberID,
           s.SubscriberName,
           sh.Title,
           sh.Genre,
           sh.ReleaseYear,
           wh.WatchTime
    from WatchHistory wh
    join Subscribers s ON wh.SubscriberID = s.SubscriberID
    join Shows sh ON wh.ShowID = sh.ShowID
    where s.SubscriberID = sub_id
    order by sh.Title;
END$$

DELIMITER ;

CALL GetWatchHistoryBySubscriber(2);
