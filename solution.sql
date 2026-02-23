-- Find the forum post written in April 2048 that mentions EmptyStack and dad
SELECT *
FROM forum_posts
WHERE
  date BETWEEN '2048-04-01' AND '2048-05-01'
  AND content ILIKE '%emptystack%'
  AND content ILIKE '%dad%';


  id   |     title     |                                                                                              content                                                                                               |        date         |     author     
-------+---------------+----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+---------------------+----------------
 nbZY_ | Get rich fast | You should all invest in EmptyStack Solutions soon or you'll regret it. My dad works there and he's got some serious inside intel. Their self-driving taxis are the future and the future is here. | 2048-04-08 00:00:00 | smart-money-44
(1 row)


-- The author of that post is 'smart-money-44'
SELECT *
FROM forum_accounts
WHERE username = 'smart-money-44';


    username    | first_name | last_name 
----------------+------------+-----------
 smart-money-44 | Brad       | Steele

-- The full name of 'smart-money-44' is 'Brad Steele'.
-- Find other forum accounts with the same last name.
SELECT *
FROM forum_accounts
WHERE last_name = 'Steele';


    username     | first_name | last_name 
-----------------+------------+-----------
 sharp-engine-57 | Andrew     | Steele
 stinky-tofu-98  | Kevin      | Steele
 smart-money-44  | Brad       | Steele

-- Find EmptyStack employees with the same last name.
SELECT *
FROM emptystack_accounts
WHERE last_name = 'Steele';

    username    |  password   | first_name | last_name 
----------------+-------------+------------+-----------
 triple-cart-38 | password456 | Andrew     | Steele
 lance-main-11  | password789 | Lance      | Steele

-- There is only one overlap: Andrew Steele.
-- His username is 'triple-cart-38' and his password is 'password456'.

-- Providing those credentials to `node mainframe` will create `emptystack.sql`,
-- which adds the tables "emptystack_messages" and "emptystack_projects" to the database.

-- Find the message that mentions a project with self-driving taxis.
SELECT *
FROM emptystack_messages
WHERE
  body ILIKE '%taxi%'
  OR body ILIKE '%project%';



                      List of tables
 Schema |        Name         | Type  |     Owner      
--------+---------------------+-------+----------------
 public | emptystack_accounts | table | andreymikhalev
 public | forum_accounts      | table | andreymikhalev
 public | forum_posts         | table | andreymikhalev


  ...skipping...
  id   |     from     |       to       |   subject    |                            body                            
-------+--------------+----------------+--------------+------------------------------------------------------------
 LidWj | your-boss-99 | triple-cart-38 | Project TAXI | Deploy Project TAXI by end of week. We need this out ASAP.

-- That message is sent from 'your-boss-99'. Let's get their password.
SELECT *
FROM emptystack_accounts
WHERE username = 'your-boss-99';

-- Their password is 'notagaincarter'.
   username   |    password    | first_name | last_name 
--------------+----------------+------------+-----------
 your-boss-99 | notagaincarter | Skylar     | Singer

-- Let's also get the ID of project TAXI.
SELECT *
FROM emptystack_projects
WHERE code = 'TAXI';


    id    | code 
----------+------
 DczE0v2b | TAXI

-- Providing those credentials to `node mainframe -stop` will complete the workshop!