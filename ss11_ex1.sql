call cancelappointment(105);

drop procedure if exists cancelappointment;

delimiter //
create procedure cancelappointment(in p_appointment_id int)
begin
    update appointments
    set status = 'cancelled'
    where appointment_id = p_appointment_id
      and status = 'pending';
end //
delimiter ;

call cancelappointment(104);
call cancelappointment(105);

select appointment_id, status
from appointments
where appointment_id in (104,105);
