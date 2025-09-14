

Select to_user_id
from messages
where from_user_id = (
    Select id from users where username = 'creativewisdom377'
)
group by to_user_id
order by count(messages.id) DESC
limit 3;

