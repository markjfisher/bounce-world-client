#include <cmoc.h>
#include <coco.h>

void key_poll(void);

void pause(uint8_t count)
{
    if (!count)
        return;
    setTimer(0);
    while (getTimer() < count)
        key_poll();
}

void wait_vsync()
{
    pause(1);	
}

