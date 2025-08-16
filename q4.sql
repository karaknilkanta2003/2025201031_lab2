use Lab2DB;

drop procedure if exists SendWatchTimeReport;
DELIMITER $$

create procedure SendWatchTimeReport()
begin
    declare done INT DEFAULT 0;
    declare sid INT;

    
    declare cur CURSOR FOR
        select distinct SubscriberID
        FROM WatchHistory
        ORDER BY SubscriberID;

    declare continue handler for not found set done = 1;

    open cur;
    read_loop: LOOP
        fetch cur INTO sid;
        IF done THEN
            leave read_loop;
        END IF;

        
        CALL GetWatchHistoryBySubscriber(sid);
    end loop;
    CLOSE cur;
END$$

DELIMITER ;

call SendWatchTimeReport();
