/// @description Swipe Action Individualy
if (device_mouse_check_button_pressed(0, mb_left))
    {
    Swipe = true;
    MouseXStart = mouse_x;
    MouseYStart = mouse_y;
    }

if (Swipe = true)
{
MouseX = mouse_x;
MouseY = mouse_y;
SwipeTime++;
PD = point_direction(MouseXStart, MouseYStart, MouseX, MouseY);

    if (device_mouse_check_button_released(0, mb_left))
    {
    Swipe = false;
    SwipeSpeed = point_distance(MouseXStart, MouseYStart, MouseX, MouseY) / SwipeTime;
    SwipeTime = 0;
 
        if ((PD > 315) and (PD < 45)) //Right
        and (SwipeSpeed > 4.5)
        {
         // code is executed for swiping right // 
        } else
        if ((PD > 45) and (PD < 135)) //Up
        and (SwipeSpeed > 4.5)
        {
         // code is executed for swiping up //   
        } else
        if ((PD > 135) and (PD < 225)) //Left
        and (SwipeSpeed > 4.5)
        {
         // code is executed for swiping left // 
        } else
        if ((PD > 225) and (PD < 315)) //Down
        and (SwipeSpeed > 4.5)
        {
         // code is executed for swiping down //       
        }
    }
}

