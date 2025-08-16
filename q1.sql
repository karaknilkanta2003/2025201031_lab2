use Lab2DB;


drop procedure if exists ListAllSubscribers;
DELIMITER $$

create procedure ListAllSubscribers()
begin
    declare done INT DEFAULT 0;
    declare subName VARCHAR(100);

    declare cur CURSOR FOR 
        select SubscriberName FROM Subscribers ORDER BY SubscriberID;

    declare CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO subName;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT subName AS Subscriber;
    END LOOP;
    CLOSE cur;
END$$

DELIMITER ;

call ListAllSubscribers();
