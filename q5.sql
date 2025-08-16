use Lab2DB;

drop procedure if exists SubscriberWatchHistoryReport;
DELIMITER $$

create procedure SubscriberWatchHistoryReport()
begin
    declare done INT DEFAULT 0;
    declare sid INT;

    
    declare cur CURSOR FOR
        select SubscriberID
        from Subscribers
        order by SubscriberID;

    declare continue handler for not found set done = 1;

    open cur;
    read_loop: LOOP
        fetch cur INTO sid;
        IF done THEN
            leave read_loop;
        END IF;

        
        call GetWatchHistoryBySubscriber(sid);
    end loop;
    close cur;
end$$

DELIMITER ;

CALL SubscriberWatchHistoryReport();

