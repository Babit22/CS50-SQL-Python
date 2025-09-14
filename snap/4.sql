

Select username from users where id =(
Select to_user_id
from messages
group by to_user_id
order by count(messages.id) DESC
limit 1);

