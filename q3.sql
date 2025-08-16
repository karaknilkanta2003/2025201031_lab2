use Lab2DB;

drop procedure if exists AddSubscriberIfNotExists;
DELIMITER $$

create procedure AddSubscriberIfNotExists(IN subName VARCHAR(100))
begin
    declare cnt INT DEFAULT 0;
    declare next_id INT;

    select COUNT(*) INTO cnt
    from Subscribers
    where SubscriberName = subName;

    IF cnt = 0 THEN
        
        SELECT COALESCE(MAX(SubscriberID), 0) + 1
        into next_id
        from Subscribers;

        insert into Subscribers(SubscriberID, SubscriberName, SubscriptionDate)
        VALUES (next_id, subName, CURDATE());

        select CONCAT('Inserted new subscriber with ID ', next_id) AS Message;
    else
        select CONCAT(subName, ' already exists!') AS Message;
    END IF;
END$$

DELIMITER ;

-- CALL AddSubscriberIfNotExists('Sophia Lee');-- already exists
CALL AddSubscriberIfNotExists('Nilkanta');-- add new one